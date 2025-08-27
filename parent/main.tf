module "rg" {
    source = "../child/rg"
    rg_name = "rg-joey"
    location = "westus"
}

module "sa" {
    source ="../child/sa"
    depends_on = [ module.rg ]
    storage_name = "sajoey1"
    rg_name = "rg-joey"
    location = "westus"
    account_tier = "Standard"
    account_replication_type = "GRS"

  
}