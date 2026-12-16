#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <vector>
using namespace std;
using U=__uint128_t;
int pc(U x){return __builtin_popcountll((uint64_t)x)+__builtin_popcountll((uint64_t)(x>>64));}
int first(U x){uint64_t a=x;return a?__builtin_ctzll(a):64+__builtin_ctzll((uint64_t)(x>>64));}
using View=array<int,3>;using Seat=array<int,5>;
vector<View> V;vector<Seat> P;array<U,120> m;array<U,100> inv;
array<U,25> ker;vector<int> cands[120];
int vi(View v){auto it=lower_bound(V.begin(),V.end(),v);assert(it!=V.end()&&*it==v);return it-V.begin();}
bool cover(U target){if(!target)return true;int best=-1,minsz=101;vector<int> opts;
 for(U t=target;t;t&=t-1){int p=first(t);vector<int> cs;for(int v:cands[p])if((inv[v]&target)==inv[v])cs.push_back(v);if((int)cs.size()<minsz){minsz=cs.size();best=p;opts=cs;if(minsz==0)return false;if(minsz==1)break;}}
 assert(best>=0);for(int v:opts)if(cover(target^inv[v]))return true;return false;
}
int main(){Seat p={0,1,2,3,4};do{P.push_back(p);array<int,7> q={-1,p[0],p[1],p[2],p[3],p[4],-1};for(int i=0;i<5;i++)V.push_back({q[i],q[i+1],q[i+2]});}while(next_permutation(p.begin(),p.end()));sort(V.begin(),V.end());V.erase(unique(V.begin(),V.end()),V.end());assert(V.size()==100&&P.size()==120);
 for(int s=0;s<120;s++){p=P[s];array<int,7> q={-1,p[0],p[1],p[2],p[3],p[4],-1};for(int i=0;i<5;i++){int v=vi({q[i],q[i+1],q[i+2]});m[s]|=U(1)<<v;inv[v]|=U(1)<<s;}}
 int k=0;for(int a=0;a<5;a++)for(int b=0;b<5;b++)if(a!=b){U z=(U(1)<<vi({-1,a,b}))|(U(1)<<vi({a,b,-1}));for(int c=0;c<5;c++)if(c!=a&&c!=b){z|=U(1)<<vi({a,b,c});z|=U(1)<<vi({c,a,b});}ker[k++]=z;}
 for(int a=0;a<5;a++){U z=0;for(int b=0;b<5;b++)for(int c=0;c<5;c++)if(a!=b&&a!=c&&b!=c){z|=U(1)<<vi({a,b,c});z|=U(1)<<vi({b,c,-1});}ker[k++]=z;}
 assert(k==25);for(U z:ker)for(U s:m)assert(pc(z&s)%2==0);
 U x=0;uint64_t valid=0,gaps=0;int best=101;uint32_t bestword=0;uint64_t hist[101]={};
 for(uint32_t t=1;t<(1u<<25);t++){
  x^=ker[__builtin_ctz(t)];int sz=pc(x);if(sz>40)continue;U target=0;bool ok=true;
  for(int s=0;s<120;s++){int a=pc(x&m[s]);if(a>2){ok=false;break;}if(a==2)target|=U(1)<<s;}
  if(!ok)continue;valid++;hist[sz]++;assert(pc(target)==3*sz);
  for(int s=0;s<120;s++)cands[s].clear();for(int v=0;v<100;v++)if((inv[v]&target)==inv[v])for(U r=inv[v];r;r&=r-1)cands[first(r)].push_back(v);
  if(!cover(target)){gaps++;uint32_t word=t^(t>>1);if(sz<best){best=sz;bestword=word;}printf("gap support %d word %u\n",sz,word);}
 }
 printf("valid %llu improved gaps %llu best %d word %u\n",(unsigned long long)valid,(unsigned long long)gaps,best,bestword);for(int i=0;i<=100;i++)if(hist[i])printf("%d %llu\n",i,(unsigned long long)hist[i]);
}
