from pathlib import Path
import re

FILE = Path("src/app/app.html")   # <-- change if needed

html = FILE.read_text(encoding="utf-8")

# ----------------------------------------
# Basic replacements
# ----------------------------------------

replacements = {
    "NeoApps": "OMH",
    "About Neo Apps": "About OMH",

    "Our Portfolio": "Our Services",
    "#projects": "#services",
    "id=\"projects\"": "id=\"services\"",
    "'projects'": "'services'",

    "Portfolio": "Services",

    "Modern internal systems":
        "Professional Accounting & Financial Consultancy",

    "without spreadsheets or manual work.":
        "Trusted accounting solutions for businesses.",

    """Custom web applications and internal tools that streamline operations,
      improve visibility, and support smarter decisions.""":
        """Professional accounting, bookkeeping, financial reporting,
      tax consultation, payroll services and business advisory tailored
      to your business.""",

    "How we support day-to-day operations":
        "Professional Accounting Services",

    """We provide IT solutions that help teams operate more efficiently,
          reduce manual effort, and work with clearer, more reliable data.""":
        """We provide professional accounting and financial consultancy
          services that help businesses remain organized, compliant,
          and financially informed.""",

    "Operational dashboards": "Bookkeeping",
    "Process automation": "Financial Statements",
    "Custom business applications": "Tax Consultation",
    "Reporting & analysis": "Business Advisory",

    """Centralized dashboards that bring key metrics,
            activity, and status into one clear view.""":
        "Maintain accurate financial records and bookkeeping.",

    """Automation of recurring tasks and approvals to
            improve consistency and reduce operational load.""":
        "Preparation of financial statements and accounting reports.",

    """Purpose-built web applications tailored to
            your organization’s structure and requirements.""":
        "Professional tax consultation and regulatory compliance support.",

    """Structured reports and insights designed to
            support planning, oversight, and decisions.""":
        "Business financial advice to support growth and informed decisions.",

    """Neo Apps is an IT solutions studio focused on designing and
          building custom web applications and internal business systems.""":
        """OMH Accounting Consultancy provides professional accounting,
          bookkeeping and financial consultancy services for businesses
          across Bahrain.""",

    """We help organizations replace manual processes, spreadsheets,
          and disconnected tools with reliable, purpose-built software
          that supports daily operations and decision-making.""":
        """Our goal is to deliver accurate financial records,
          professional advice and dependable accounting services
          tailored to every client's needs.""",

    """Our approach starts with understanding real workflows,
          operational constraints, and technical requirements before
          development begins. This ensures the systems we deliver are
          practical, scalable, and easy to adopt.""":
        """We work closely with every client to understand their
          financial requirements and provide practical accounting
          solutions with professionalism and confidentiality.""",

    """Most engagements begin with a focused prototype or pilot,
          allowing teams to validate the solution early before
          expanding it into a full production system.""":
        """Our commitment is to accuracy, integrity and long-term
          relationships built on trust.""",

    "Let’s talk about your workflow":
        "Let's discuss your accounting needs",

    "and see if we’re a good fit.":
        "We're here to help.",

    """Reach out if you’d like to discuss a workflow, system,
        or internal tool you’re considering.
        We’re happy to offer clarity, even if no project follows.""":
        """Contact us for bookkeeping, accounting,
        financial reporting, tax consultation or business advisory
        services.""",

    "neo.apps.bh@gmail.com":
        "osamamahdi830@hotmail.com",

    "mailto:youremail@example.com":
        "mailto:osamamahdi830@hotmail.com",

    "+97333270527":
        "+97333720077",

    "+973&nbsp;3327&nbsp;0527":
        "+973&nbsp;3372&nbsp;0077",
}

for old, new in replacements.items():
    html = html.replace(old, new)

# ----------------------------------------
# Remove all images
# ----------------------------------------

html = re.sub(
    r"<img\b[^>]*>",
    "",
    html,
    flags=re.DOTALL,
)

# ----------------------------------------
# Remove every Demo button
# ----------------------------------------

html = re.sub(
    r'<!-- Demo Link -->.*?</a>\s*',
    '',
    html,
    flags=re.DOTALL,
)

# ----------------------------------------
# Replace project titles
# ----------------------------------------

html = html.replace(
    "Stock Tracker System",
    "Bookkeeping"
)

html = html.replace(
    "Al-Ghadeer Institutional Management Platform",
    "Financial Reporting"
)

html = html.replace(
    "Artisan Accounting Management System",
    "Accounting & Business Consultancy"
)

FILE.write_text(html, encoding="utf-8")

print("✅ Converted to OMH successfully.")
