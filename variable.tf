variable "mynetworkinfo" {
  description = "mynetwork"
  type = object({
    vpc_cidr = string
    vpc_name = string
    pubsubnets = object({
        pubsubnetcidr = list(string)
        pubsubnetnames = list(string)
        pubsubnetsaz = list(string)
    })
    prisubnets = object({
        prisubnetcidr = list(string)
        prisubnetnames = list(string)
        prisubnetsaz = list(string)
    })
  })
  default = {
    vpc_cidr = "10.0.0.0/16"
    vpc_name = "myvpc2"
    pubsubnets =  {
      pubsubnetcidr = ["10.0.0.0/24","10.0.1.0/24"]
      pubsubnetnames = ["pubsub1","pubsub2"]
      pubsubnetsaz = ["ap-south-1a","ap-south-1b"]
    }
    prisubnets =  {
      prisubnetcidr = ["10.0.2.0/24","10.0.3.0/24"]
      prisubnetnames = ["prisub1","prisub2"]
      prisubnetsaz = ["ap-south-1a","ap-south-1b"]
    }
  }
}