#include <algorithm>
#include <cassert>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
struct C{int labels,nb,depth;};
bool sub(int a,int b){return (a&~b)==0;}
int pc(int a){return __builtin_popcount((unsigned)a);}
vector<C> classes(int U,const vector<int>&N,int w){
 vector<C>A;
 for(int i=0;i<w;i++)if(U>>i&1){
  auto it=find_if(A.begin(),A.end(),[&](C c){return c.nb==N[i];});
  if(it==A.end())A.push_back({1<<i,N[i],0});else it->labels|=1<<i;
 }
 sort(A.begin(),A.end(),[](C a,C b){return pc(a.nb)<pc(b.nb);});
 for(int i=0;i<(int)A.size();i++)for(int j=0;j<i;j++)if(sub(A[j].nb,A[i].nb))A[i].depth=max(A[i].depth,1+A[j].depth);
 return A;
}
int labels(int s,const vector<C>&A){int z=0;for(int i=0;i<(int)A.size();i++)if(s>>i&1)z|=A[i].labels;return z;}
int targets(int P,const vector<int>&O){int z=0;for(int i=0;i<(int)O.size();i++)if(P>>i&1)z|=O[i];return z;}
int main(){long long graphs=0,patterns=0,weights=0;
 for(int w=1;w<=4;w++){
  vector<pair<int,int>>arcs;for(int i=0;i<w;i++)for(int j=0;j<w;j++)if(i!=j)arcs.push_back({i,j});int F=(1<<w)-1;
  for(int m=0;m<(1<<(int)arcs.size());m++){
   vector<int>O(w),I(w);for(int i=0;i<w;i++)O[i]=I[i]=1<<i;
   for(int a=0;a<(int)arcs.size();a++)if(m>>a&1){auto [i,j]=arcs[a];O[i]|=1<<j;I[j]|=1<<i;}graphs++;
   for(int U=0;U<=F;U++)for(int D=0;D<=F;D++){
    auto A=classes(U,O,w),B=classes(D,I,w);int aa=A.size(),bb=B.size();
    int alpha=0,beta=0,M=0,N=0,best=0,bestclosed=0;
    for(int s=0;s<(1<<aa);s++)for(int t=0;t<(1<<bb);t++){
     int P=labels(s,A),Q=labels(t,B);if(targets(P,O)&Q)continue;
     int amin=0,bmin=0,val=0;bool closed=true;
     for(int i=0;i<aa;i++)if(s>>i&1){amin+=A[i].depth==0;val+=(pc(A[i].labels)+1)*(1<<(w-A[i].depth));for(int j=0;j<aa;j++)if(sub(A[j].nb,A[i].nb)&&!(s>>j&1))closed=false;}
     for(int i=0;i<bb;i++)if(t>>i&1){bmin+=B[i].depth==0;val+=(pc(B[i].labels)+1)*(1<<(w-B[i].depth));for(int j=0;j<bb;j++)if(sub(B[j].nb,B[i].nb)&&!(t>>j&1))closed=false;}
     alpha=max(alpha,amin+bmin);beta=max(beta,pc(P)+pc(Q));best=max(best,val);if(closed)bestclosed=max(bestclosed,val);
    }
    int directBeta=0;
    for(int s=0;s<=F;s++)if(sub(s,U)){
     int avail=D&~targets(s,O);directBeta=max(directBeta,pc(s)+pc(avail));
     int q=F^s;if(!sub(q,D)||(targets(s,O)&q))continue;N++;
     bool ok=true;for(int i=0;i<w;i++)for(int j=0;j<w;j++)if(i!=j){if((s>>i&1)&&(s>>j&1)&&sub(O[j],O[i]))ok=false;if((q>>i&1)&&(q>>j&1)&&sub(I[i],I[j]))ok=false;}
     M+=ok;
    }
    assert(alpha<=beta&&beta<=w&&beta==directBeta);assert((alpha==w)==(M>0));assert((beta==w)==(N>0));assert(best==bestclosed);assert(alpha*(1<<(w+1))<=best&&best<=beta*(1<<(w+1)));
    patterns++;weights++;
   }
  }
 }
 cout<<"PASS "<<graphs<<" digraphs, "<<patterns<<" graph/endpoint patterns: alpha=w iff M>0, beta=w iff N>0, independent-set compression, t=1/2 weighted closure and bounds\n";
}
