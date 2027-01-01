from condastats import overall, pkg_platform, data_source

overall(["pandas", "numpy"], month="2027-01")
pkg_platform("pandas", month="2027-01")
data_source("pandas", start_month="2027-01", end_month="2027-06", monthly=True)
