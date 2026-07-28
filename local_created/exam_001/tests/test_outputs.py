"""Tests for log analysis output."""
import os

REPORT_PATH = "/output/report.txt"


def test_report_exists():
    assert os.path.exists(REPORT_PATH), f"Report file not found at {REPORT_PATH}"


def test_top_ip_section():
    with open(REPORT_PATH, 'r') as f:
        content = f.read()
    assert "=== Top IP ===" in content, "Top IP section missing"


def test_top_ip_content():
    with open(REPORT_PATH, 'r') as f:
        content = f.read()
    assert "192.168.1.100" in content, "Top IP should be 192.168.1.100"
    assert "5 requests" in content, "Top IP should have 5 requests"


def test_status_section():
    with open(REPORT_PATH, 'r') as f:
        content = f.read()
    assert "=== Status Code Distribution ===" in content, "Status Code Distribution section missing"


def test_status_codes():
    with open(REPORT_PATH, 'r') as f:
        content = f.read()
    assert "200:" in content, "Status code 200 missing"
    assert "404:" in content, "Status code 404 missing"