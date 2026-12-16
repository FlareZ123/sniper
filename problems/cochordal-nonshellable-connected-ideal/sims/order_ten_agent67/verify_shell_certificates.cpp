#include <algorithm>
#include <array>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <sstream>
#include <stdexcept>
#include <string>
#include <unordered_set>
#include <vector>
using namespace std;
using M=uint32_t;
int size(M x){return __builtin_popcount(x);}
bool conn(M S,const vector<M>&adj){if(!S)return false;M a=S&-S,b=0;
  while(a!=b){b=a;for(int v=0;v<(int)adj.size();v++)if(a&(1u<<v))a|=adj[v]&S;}return a==S;}
int main(int argc,char**argv){
  if(argc!=3)throw runtime_error("Usage: verify_shell_certificates DIM FILE");
  int dim=stoi(argv[1]);ifstream file(argv[2]);if(!file)throw runtime_error("Missing file");
  string line;uint64_t graphs=0,facets=0,attachments=0;unordered_set<uint64_t> graphkeys;
  while(getline(file,line)){
    istringstream row(line);int n;string es,os;if(!(row>>n>>es>>os))throw runtime_error("Malformed certificate");
    vector<M> adj(n);replace(es.begin(),es.end(),'-',' ');replace(es.begin(),es.end(),',',' ');
    istringstream edges(es);int a,b;while(edges>>a>>b){if(a<0||b<=a||b>=n)throw runtime_error("Bad edge");
      adj[a]|=1u<<b;adj[b]|=1u<<a;}
    uint64_t graphcode=0;for(int i=1;i<n;i++)for(int j=0;j<i;j++)graphcode=(graphcode<<1)|((adj[i]>>j)&1);
    if(n>10||!graphkeys.insert(graphcode|(uint64_t(n)<<60)).second)throw runtime_error("Unsupported order or repeated graph record");
    replace(os.begin(),os.end(),',',' ');istringstream orderstream(os);vector<M> order;M F;
    while(orderstream>>F)order.push_back(F);
    M all=(1u<<n)-1;vector<M> expected;
    for(M U=1;U<=all;U++)if(size(U)==dim+1&&conn(all^U,adj))expected.push_back(U);
    auto sorted=order;sort(sorted.begin(),sorted.end());
    if(sorted!=expected)throw runtime_error("Missing, invalid, or repeated facet");
    vector<unsigned char> seen(1u<<n);seen[0]=1;bool first=true;
    for(M F:order){
      if(!first){int maxfaces=0;
        for(M U=F;U;U=(U-1)&F)if(seen[U]){
          bool maximal=true;for(M T=F^U;T;T&=T-1)if(seen[U|(T&-T)]){maximal=false;break;}
          if(maximal){maxfaces++;if(size(U)!=dim)throw runtime_error("Nonpure shelling intersection");}
        }
        if(maxfaces==0)throw runtime_error("Empty shelling intersection");attachments++;
      }
      for(M U=F;U;U=(U-1)&F)seen[U]=1;first=false;facets++;
    }
    graphs++;
  }
  cout<<"DIM="<<dim<<" graphs="<<graphs<<" exact_facets="<<facets<<" pure_intersections="<<attachments<<" independent_face_table_verification=PASS\n";
}
