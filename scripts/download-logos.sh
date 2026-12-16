#!/bin/bash

# Create logos directory if it doesn't exist
mkdir -p dist/logos

failed=0

# Saves to a temporary file and replaces the logo only after a complete, successful download,
# so an HTTP error page or a cut-off transfer never overwrites a working logo.
# mktemp creates the file readable by its owner only; the logos are public web assets, so the
# file gets the usual 644 mode before it replaces one.
download() {
    local url=$1 dest=$2 tmp
    tmp=$(mktemp "$dest.XXXXXX") || { failed=1; return; }
    if curl -fsSL "$url" -o "$tmp" && chmod 644 "$tmp" && mv -f "$tmp" "$dest"; then
        return
    fi
    rm -f "$tmp"
    echo "Failed to refresh $dest from $url; kept the existing file" >&2
    failed=1
}

# Download Kafka logo
download "https://github.com/apache/spark-website/raw/asf-site/images/kafka.png" dist/logos/kafka.png

# Download Apache Spark logo
download "https://github.com/apache/spark-website/raw/asf-site/images/spark-logo-trademark.png" dist/logos/spark.png

# Download Flink logo
download "https://raw.githubusercontent.com/apache/flink/master/docs/static/flink-header-logo.svg" dist/logos/flink.svg

# Download Apache Beam logo
download "https://raw.githubusercontent.com/apache/beam/master/website/www/site/static/images/logos/full-color/name-right/beam-logo-full-color-name-right.svg" dist/logos/beam.svg

# Download Apache Iceberg logo
download "https://raw.githubusercontent.com/apache/iceberg/main/site/docs/assets/images/Iceberg-logo.png" dist/logos/iceberg.png

# Download Delta Lake logo
download "https://github.com/apache/spark-website/raw/asf-site/images/delta-lake-logo.png" dist/logos/delta.png

# Convert SVGs to PNGs using ImageMagick if available
if command -v convert &> /dev/null; then
    for logo in kafka flink delta; do
        convert dist/logos/$logo.svg dist/logos/$logo.png
    done
fi

exit $failed
