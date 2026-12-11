// Exact prime-quotient collision-lattice certificate. C++17 + Boost headers.
// Reproduce: ./primequotient 3 5 7 11 13 17 19 23 29 31 37 41 43 47 53 59 61
// Every minimally complete sequence without an indexed-unique residue
// has collision lattice of index q in the distinct oriented residue types.
#include <algorithm>
#include <array>
#include <cassert>
#include <boost/multiprecision/cpp_int.hpp>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std; using Z=boost::multiprecision::cpp_int; using U=uint64_t;
int q; U mask;vector<int>A;array<int,32>cnt;U nodes=0,full=0,mincomp=0,nonunique=0,maxmin=0;vector<int>maxA;U indexq=0,indexother=0;Z maxIndex=0;
U rot(U x,int a){return ((x<<a)|(x>>(q-a)))&mask;}
U support_skip(int k){U s=1;for(int i=0;i<(int)A.size();i++)if(i!=k)s|=rot(s,A[i]);return s;}
bool canonical(){for(int i=1;i<(int)A.size();i++){int a=A[i];if(a==A[i-1])continue;for(int r=1;r<=q/2;r++){int x=(a*r)%q;x=min(x,q-x);int z=cnt[x]-cnt[r];if(z>0)return false;if(z<0)break;}}return true;}
Z index(){int m=A.size();vector<int>types=A;types.erase(unique(types.begin(),types.end()),types.end());int d=types.size();vector<int>typ;for(int a:A)typ.push_back(lower_bound(types.begin(),types.end(),a)-types.begin());array<U,64>R{},T{};U S=1;vector<vector<Z>>B(d,vector<Z>(d));
 for(int i=0;i<m;i++){
  T=R;int a=A[i];U shifted=rot(S,a);
  for(int x=0;x<q;x++)if(shifted>>x&1){U t=R[(x+q-a)%q]|(1ULL<<i);if(!(S>>x&1)){T[x]=t;continue;}
   vector<Z>v(d);for(int j=0;j<=i;j++)v[typ[j]]+=(int)(t>>j&1)-(int)(R[x]>>j&1);
   // Exact unimodular Euclidean row elimination, preserving the row lattice.
   for(int j=0;j<d;j++)if(v[j]!=0){if(B[j][j]==0){if(v[j]<0)for(int l=j;l<d;l++)v[l]=-v[l];B[j]=v;break;}
    while(v[j]!=0){Z k=v[j]/B[j][j];for(int l=j;l<d;l++)v[l]-=k*B[j][l];if(v[j]!=0){swap(v,B[j]);if(B[j][j]<0)for(int l=j;l<d;l++)B[j][l]=-B[j][l];}}
   }
  }S|=shifted;R=T;
 }
 Z ind=1;for(int j=0;j<d;j++)ind*=B[j][j];return ind;
}
void analyze(){full++;for(int i=0;i<(int)A.size();i++){if(i&&A[i]==A[i-1])continue;if(support_skip(i)==mask)return;}mincomp++;
 array<U,64>C{},D{};C[0]=1;for(int a:A){for(int i=0;i<q;i++)D[i]=C[i]+C[(i+q-a)%q];C=D;}
 U mc=*min_element(C.begin(),C.begin()+q);assert(mc>=2);nonunique++;Z I=index();if(I==q)indexq++;else{indexother++;cerr<<"OTHER q="<<q<<" index="<<I<<" min="<<mc<<" A=";for(int a:A)cerr<<" "<<a;cerr<<endl;exit(1);}if(mc>maxmin){maxmin=mc;maxA=A;}
}
void dfs(int lo,U S,U one){nodes++;if(S==mask){if(!one)analyze();return;}for(int a=lo;a<=q/2;a++){U R=rot(S,a);U T=S|R;U V=(one&~R)|(rot(one,a)&~S);A.push_back(a);cnt[a]++;if(canonical())dfs(a,T,V);cnt[a]--;A.pop_back();}}
int main(int argc,char**argv){for(int i=1;i<argc;i++){q=atoi(argv[i]);assert(q>=3&&q<64);mask=(1ULL<<q)-1;nodes=full=mincomp=nonunique=maxmin=indexq=indexother=0;maxA.clear();A={1};cnt.fill(0);cnt[1]=1;dfs(1,3,3);cout<<q<<" nodes "<<nodes<<" fullnu "<<full<<" canonical mincomp nu "<<nonunique<<" indexq "<<indexq<<" maxmin "<<maxmin<<" witness";for(int a:maxA)cout<<" "<<a;cout<<endl;}}
