#define main oldmain
#include "enum.cpp"
#undef main
#include <cstdint>
extern "C" int graph(int nf,const int* F,int nv,const int* V,int rs,uint64_t* adj, uint8_t* ok){
 vector<W> C,R,T;for(int k=0;k<nf;k++){if(!sp.add(C,R,F[k],&T))return 0;C.push_back(F[k]);R=move(T);}
 int nb=(nv+63)/64;fill(adj,adj+nv*nb,0ull);
 for(int i=0;i<nv;i++){
  bool sparse=false;for(W v:C)if(ac(v)>0&&ac(v)<=rs&&ac(v)==ac(V[i])&&bc(v)==bc(V[i]))sparse=true;
  if(sparse||!sp.add(C,R,V[i],&T)){ok[i]=0;continue;}ok[i]=1;C.push_back(V[i]);
  for(int j=0;j<i;j++)if(ok[j]&&!(ac(V[i])<=rs&&ac(V[i])==ac(V[j])&&bc(V[i])==bc(V[j]))&&sp.add(C,T,V[j])){adj[i*nb+j/64]|=1ull<<(j%64);adj[j*nb+i/64]|=1ull<<(i%64);}
  C.pop_back();
 }return 1;
}
