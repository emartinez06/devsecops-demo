#!/bin/bash
set -e

#APP_NAME=mywebapp
APP_NAME=mywebapp-secure
#VERSION=INSECURE
VERSION=SECURE

#BUILD: Clenaup old container/build image
docker rm -f $APP_NAME 2>/dev/null || true
docker build -t $APP_NAME:$VERSION . 
#docker scout cves $APP_NAME:$VERSION --output ./vulns.txt
#docker scout cves $APP_NAME:$VERSION --only-severity critical --exit-code
docker scout sbom $APP_NAME:$VERSION --output webapp.sbom

#TEST: Run the container
docker run -d -p 80:80 --name $APP_NAME $APP_NAME:$VERSION