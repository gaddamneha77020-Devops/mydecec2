locals {
  value = length(var.mynetworkinfo.pubsubnets[0].pubsubnetcidr)
}
locals {
  pr_value = length(var.mynetworkinfo.prisubnets.prisubnetcidr)
}