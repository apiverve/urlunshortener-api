from setuptools import setup, find_packages

import os
lib_folder = os.path.dirname(os.path.realpath(__file__))
requirements_file = os.path.join(lib_folder, 'requirements.txt')
install_requires = ["requests >= 2.25.1", "setuptools >= 56.0.0"]
if os.path.exists(requirements_file):
    with open(requirements_file, 'r') as f:
        install_requires = f.read().splitlines()

setup(
    name='apiverve_urlunshortener',
    version='1.2.8',
    packages=find_packages(),
    include_package_data=True,
    install_requires=install_requires,
    description='URL Unshortener expands shortened links to reveal their final destination URL and destination domain. Send any short link to inspect the resolved address, redirect count, final HTTP status and whether the link's own domain is a known URL shortener; paid plans add the full redirect chain with each hop's status, a phishing check on the destination, and loop and HTTPS-downgrade flags.',
    author='APIVerve',
    author_email='hello@apiverve.com',
    url='https://apiverve.com/marketplace/urlunshortener?utm_source=pypi&utm_medium=referral&utm_content=homepage',
    classifiers=[
        'Programming Language :: Python :: 3',
        'Operating System :: OS Independent',
    ],
    python_requires='>=3.6',
)