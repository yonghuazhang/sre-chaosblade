#!/bin/bash -e
# Build blade rpm package
# This script should be run in the directory where it is located.
# It will create an rpm package of the blade tool and save it to the current directory.
# The script will also check if the blade tool is installed and if not, it will install it.
PACKAGE_NAME="chaosblade"
PACKAGE_VERSION="1.7.5"
TAR_FILE="${PACKAGE_NAME}-${PACKAGE_VERSION}.tar.gz"
BUILD_DIR="/tmp/${PACKAGE_NAME}-build"
RPM_OUTPUT_DIR="$(pwd)/rpms"

# Ensure the tar.gz file exists
if [ ! -f "${TAR_FILE}" ]; then
  echo "Error: ${TAR_FILE} not found in the current directory."
  exit 1
fi

# Prepare build directories
echo "Preparing build directories..."
#rm -rf "${BUILD_DIR}"
mkdir -p "${BUILD_DIR}"/{BUILD,RPMS,SOURCES,SPECS,SRPMS}
mkdir -p "${RPM_OUTPUT_DIR}"

# Extract source files
echo "Extracting source files..."
tar -xzf "${TAR_FILE}" -C "${BUILD_DIR}/SOURCES"
cp ${TAR_FILE} ${BUILD_DIR}/SOURCES
# Create SPEC file
echo "Creating SPEC file..."
cat > "${BUILD_DIR}/SPECS/${PACKAGE_NAME}.spec" <<EOF
Name:           ${PACKAGE_NAME}
Version:        ${PACKAGE_VERSION}
Release:        1%{?dist}
Summary:        Chaos engineering tool for testing system resilience

License:        Apache-2.0
URL:            https://github.gopayinc.com.cn/SRE/sre-chaosblade
Source0:        %{name}-%{version}.tar.gz

BuildArch:      x86_64

%description
ChaosBlade is a chaos engineering tool that helps you test the resilience of your system.

%prep
%setup -q

%build
echo "No build step required for ChaosBlade."

%install
rm -rf %{buildroot}
mkdir -p %{buildroot}/usr/local/${PACKAGE_NAME}
ls -lsh ./**/*
cp -r * %{buildroot}/usr/local/${PACKAGE_NAME}

%files
/usr/local/${PACKAGE_NAME}

%changelog
* $(date "+%a %b %d %Y") Your Name <your.email@example.com> - ${PACKAGE_VERSION}-1
- Initial RPM package for ChaosBlade
EOF

# Build RPM package
echo "Building RPM package..."
rpmbuild --nodeps --define "_topdir ${BUILD_DIR}" -bb "${BUILD_DIR}/SPECS/${PACKAGE_NAME}.spec"

# Move RPM to output directory
echo "Moving RPM package to output directory..."
find "${BUILD_DIR}/RPMS" -name "*.rpm" -exec mv {} "${RPM_OUTPUT_DIR}" \;

echo "RPM package created successfully in ${RPM_OUTPUT_DIR}"



