// Exact pairwise support elimination for the unique 11-four-secant geometry.
#define GRAPH_LINE_CAP 4
#define MULTISECANT_LIBRARY
#include "multisecant_csp122.cpp"
int main(){
 prep();lower=7;
 array<P,14> U={P{0,0,1},{0,1,1},{0,4,1},{1,0,1},{1,1,1},{1,5,1},{4,0,1},{4,4,1},{4,5,1},{5,1,1},{5,4,1},{5,5,1},{0,1,0},{1,0,0}};
 CSP C(U,1);assert(!C.empty&&C.n==12);vector<int> live[14];
 for(int i:C.ids){assert(C.L[i].c==7);for(int f=0;f<(int)C.cat[i]->size();f++)live[i].push_back(f);cerr<<"i="<<i<<" catalog="<<live[i].size()<<'\n';}
 uint64_t tests=0,removed=0;bool changed=true;
 while(changed){changed=false;
  for(int i:C.ids)for(int j:C.ids)if(i!=j){
   vector<int> next;
   for(int f:live[i]){bool ok=false;for(int g:live[j]){++tests;if(!compare(C.C[i][j].mom[f],C.C[j][i].mom[g],C.C[i][j].multi).ok.empty()){ok=true;break;}}if(ok)next.push_back(f);}
   if(next.size()!=live[i].size()){removed+=live[i].size()-next.size();changed=true;live[i]=move(next);}
   if(live[i].empty()){
    cerr<<"empty i="<<i<<" neighbor="<<j<<" tests="<<tests<<" removed="<<removed<<" catalogs="<<cache.size()<<" prefixes="<<prefixes<<'\n';
    cout<<"EXCLUDED\n";return 0;
   }
  }
 }
 cerr<<"UNRESOLVED: all domains nonempty\n";return 1;
}
