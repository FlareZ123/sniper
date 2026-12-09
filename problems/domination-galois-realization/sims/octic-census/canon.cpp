#include <bits/stdc++.h>
using namespace std; using U=uint64_t;
U canon(U code,int n){
 int A[10]={},color[10],newc[10],perm[10];
 for(int j=1;j<n;++j)for(int i=0;i<j;++i)if(code>>(j*(j-1)/2+i)&1)A[i]|=1<<j,A[j]|=1<<i;
 for(int i=0;i<n;++i)color[i]=__builtin_popcount((unsigned)A[i]);
 for(;;){
  U sig[10],keys[10];
  for(int i=0;i<n;++i){U s=0;for(int j=0;j<n;++j)if(A[i]>>j&1)s+=U(1)<<(4*color[j]);sig[i]=(U(color[i])<<40)|s;keys[i]=sig[i];}
  sort(keys,keys+n);int k=unique(keys,keys+n)-keys;bool same=true;
  for(int i=0;i<n;++i){newc[i]=lower_bound(keys,keys+k,sig[i])-keys; if(newc[i]!=color[i])same=false;}
  copy(newc,newc+n,color); if(same||k==n)break;
 }
 iota(perm,perm+n,0);sort(perm,perm+n,[&](int i,int j){return color[i]<color[j]||(color[i]==color[j]&&i<j);});
 int end[10];for(int i=0;i<n;){int j=i+1;while(j<n&&color[perm[i]]==color[perm[j]])j++;end[i]=j;i=j;}
 U best=~U(0);
 auto rec=[&](auto&&self,int s)->void{
  if(s==n){U z=0;for(int j=1;j<n;++j)for(int i=0;i<j;++i)if(A[perm[i]]>>perm[j]&1)z|=U(1)<<(j*(j-1)/2+i);if(z<best)best=z;return;}
  do{self(self,end[s]);}while(next_permutation(perm+s,perm+end[s]));
 };rec(rec,0);return best;
}
int main(int argc,char**argv){int n=atoi(argv[1]);ifstream in(argv[2]);ofstream out(argv[3]);U code;unordered_set<U> seen;seen.reserve(n==9?400000:20000);while(in>>code){for(U s=0;s<(1u<<(n-1));++s)seen.insert(canon(code|(s<<((n-1)*(n-2)/2)),n));}cerr<<"total "<<seen.size()<<"\n";for(U x:seen)out<<x<<"\n";}
