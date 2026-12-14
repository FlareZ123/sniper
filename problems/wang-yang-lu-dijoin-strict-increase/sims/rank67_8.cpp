#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <unordered_set>
#include <vector>
#include <chrono>
#include <omp.h>
using namespace std; using U=uint64_t; using V=vector<int>;
int d,r,N;
int wedge(int a,int b){int k=0,z=0;for(int i=0;i<d;i++)for(int j=i+1;j<d;j++,k++)z|=((((a>>i)&1)*((b>>j)&1))^(((a>>j)&1)*((b>>i)&1)))<<k;return z;}
int outer(int a){int k=0,z=0;for(int i=0;i<d;i++)for(int j=i+1;j<d;j++,k++)z|=(((a>>i)&1)*((a>>j)&1))<<k;return z;}
inline U xor_perm64(U x,int s){if(s&1)x=((x&0x5555555555555555ULL)<<1)|((x>>1)&0x5555555555555555ULL);if(s&2)x=((x&0x3333333333333333ULL)<<2)|((x>>2)&0x3333333333333333ULL);if(s&4)x=((x&0x0f0f0f0f0f0f0f0fULL)<<4)|((x>>4)&0x0f0f0f0f0f0f0f0fULL);if(s&8)x=((x&0x00ff00ff00ff00ffULL)<<8)|((x>>8)&0x00ff00ff00ff00ffULL);if(s&16)x=((x&0x0000ffff0000ffffULL)<<16)|((x>>16)&0x0000ffff0000ffffULL);if(s&32)x=(x<<32)|(x>>32);return x;}
struct Quot{array<int,32>b{};V free;void add(int a){for(int i=N-1;i>=0;i--)if(a>>i&1){if(b[i])a^=b[i];else{b[i]=a;return;}}}void finish(){for(int i=0;i<N;i++)if(!b[i])free.push_back(i);}int reduce(int a){for(int i=N-1;i>=0;i--)if(b[i]&&(a>>i&1))a^=b[i];int z=0,j=0;for(int i:free)z|=((a>>i)&1)<<j++;return z;}};
inline bool full(const U*p,int blocks,U last){for(int i=0;i<blocks-1;i++)if(p[i]!=~0ull)return false;return p[blocks-1]==last;}
inline void shift_or(U*dst,const U*src,int blocks,int z){int hi=z>>6,lo=z&63;if(!lo){for(int i=0;i<blocks;i++)dst[i^hi]|=src[i];}else{for(int i=0;i<blocks;i++)if(src[i])dst[i^hi]|=xor_perm64(src[i],lo);}}
bool covers(V extra){V w;for(int i=0;i<d;i++)w.push_back(1<<i);w.insert(w.end(),extra.begin(),extra.end());Quot Q;for(int a:extra)Q.add(outer(a));Q.finish();int n=Q.free.size(),m=w.size(),blocks=1<<max(0,n-6);U last=n<6?(1ull<<(1<<n))-1:~0ull;size_t M=1ull<<m;
 if(size_t(blocks)*M>size_t(150000000)){cerr<<"too much memory "<<d<<" "<<m<<" "<<n<<"\n";abort();}
 vector<U> dp(M*blocks);dp[0]=1;int W[20][20]{};for(int i=0;i<m;i++)for(int j=i+1;j<m;j++)W[i][j]=Q.reduce(wedge(w[i],w[j]));
 // for each subset, compute masks from last letter i; only pairs (i,j), j>i enter.
 for(int S=1;S<(int)M;S++){U*dst=dp.data()+size_t(S)*blocks;int B=S;while(B){int i=__builtin_ctz(B);B&=B-1;int T=B,z=0;while(T){int j=__builtin_ctz(T);T&=T-1;z^=W[i][j];}shift_or(dst,dp.data()+size_t(S^(1<<i))*blocks,blocks,z);}}
 U*dst=dp.data()+(M-1)*blocks;if(full(dst,blocks,last))return true;if(r==0)return false;vector<U>a(dst,dst+blocks),b(blocks);V f;for(int i=0;i<(1<<d);i++)f.push_back(Q.reduce(outer(i)));sort(f.begin(),f.end());f.erase(unique(f.begin(),f.end()),f.end());for(int j=0;j<r;j++){fill(b.begin(),b.end(),0);for(int z:f){shift_or(b.data(),a.data(),blocks,z);if(full(b.data(),blocks,last))return true;}a.swap(b);}return false;
}
vector<V> perms;
V canon(V x){V best;bool first=true;for(auto &p:perms){V z;z.reserve(x.size());for(int a:x)z.push_back(p[a]);sort(z.begin(),z.end());if(first||z<best){best=move(z);first=false;}}return best;}
vector<int> subspace(const V&b){V W={0};for(int a:b){int n=W.size();for(int i=0;i<n;i++)W.push_back(W[i]^a);}sort(W.begin(),W.end());W.erase(unique(W.begin(),W.end()),W.end());return W;}
// Check obstruction to left tmr>=dgoal. To extend cap, require every capped extra type inside W.
bool obstruction(const V&extra,int cap,int goal){V w;for(int i=0;i<d;i++)w.push_back(1<<i);w.insert(w.end(),extra.begin(),extra.end());if((int)w.size()<=11){bool fullcap=false;for(int a:extra)if(count(extra.begin(),extra.end(),a)>=cap)fullcap=true;if(!fullcap)return true;}
 set<V> spaces={{0}};for(int a=1;a<(1<<d);a++){spaces.insert({0,a});if(d<=7)for(int b=a+1;b<(1<<d);b++)spaces.insert(subspace({a,b}));}
 for(auto&W:spaces){bool good=true;for(int a:extra)if(count(extra.begin(),extra.end(),a)>=cap&&!binary_search(W.begin(),W.end(),a)){good=false;break;}if(!good)continue;int p=__builtin_ctz((unsigned)W.size()),q=0,z=0;for(int a:w)if(!binary_search(W.begin(),W.end(),a)){q++;z^=a;}if((p==1&&q<=9)||(p==2&&q<=6))return true;if(d==6&&d-p>3&&(q==d-p||(q==d-p+1&&binary_search(W.begin(),W.end(),z))))return true;}
 return false;
}
// Exact enumeration of all occurrence orders (skip equal occurrences).
bool covers8(V extra){V w;for(int i=0;i<d;i++)w.push_back(1<<i);w.insert(w.end(),extra.begin(),extra.end());sort(w.begin(),w.end());Quot Q;for(int a:extra)Q.add(outer(a));Q.finish();int n=Q.free.size(),m=w.size(),blocks=1<<max(0,n-6);U last=n<6?(1ull<<(1<<n))-1:~0ull;int M=1<<m;
 vector<U>a(blocks),b(blocks);vector<int> W(size_t(m)*M);for(int i=0;i<m;i++)for(int s=1;s<M;s++){int j=__builtin_ctz(s);W[size_t(i)*M+s]=W[size_t(i)*M+(s&(s-1))]^(j>i?Q.reduce(wedge(w[i],w[j])):0);}
 // The full word is sorted and diagonal changes are quotiented out. A skipped
 // duplicate occurrence is indistinguishable, as its wedge with the first is zero.
 auto rec=[&](auto&&self,int s,int h)->void{if(s==M-1){a[h>>6]|=1ull<<(h&63);return;}int T=(M-1)^s;int prev=-1;while(T){int i=__builtin_ctz(T);T&=T-1;if(w[i]==prev)continue;prev=w[i];self(self,s|(1<<i),h^W[size_t(i)*M+s]);}};rec(rec,0,0);
 if(full(a.data(),blocks,last))return true;if(r==0)return false;V f;for(int i=0;i<(1<<d);i++)f.push_back(Q.reduce(outer(i)));sort(f.begin(),f.end());f.erase(unique(f.begin(),f.end()),f.end());
 for(int j=0;j<r;j++){fill(b.begin(),b.end(),0);int ct=0;for(int z:f){shift_or(b.data(),a.data(),blocks,z);if(++ct%8==0&&full(b.data(),blocks,last))return true;}if(full(b.data(),blocks,last))return true;a.swap(b);}return false;
}
int main(int argc,char**argv){
 if(argc!=2)return 2;d=atoi(argv[1]);if(d!=7&&d!=8)return 2;r=d-6;
 int test=d==7?4:3,kmax=d==7?14:6,cap=4;N=d*(d-1)/2;
 V p(d);iota(p.begin(),p.end(),0);do{V m(1<<d);for(int a=0;a<(1<<d);a++)for(int j=0;j<d;j++)if(a>>j&1)m[a]|=1<<p[j];perms.push_back(move(m));}while(next_permutation(p.begin(),p.end()));
 set<V> prev={{}};bool failed=false;
 for(int k=1;k<=kmax;k++){
  auto t=chrono::steady_clock::now();set<V> cand;
  for(auto& x:prev)for(int a=1;a<(1<<d);a++)if(count(x.begin(),x.end(),a)<cap){V z=x;z.push_back(a);cand.insert(canon(z));}
  vector<V>C;for(auto&x:cand){bool good=true;for(int i=0;i<k&&good;i++){if(i&&x[i]==x[i-1])continue;V z=x;z.erase(z.begin()+i);if(!prev.count(canon(z)))good=false;}if(good)C.push_back(x);}
  vector<char>pass(C.size());if(k<=test){
  #pragma omp parallel for schedule(dynamic)
  for(int i=0;i<(int)C.size();i++)pass[i]=(d==7?covers(C[i]):covers8(C[i]));
  }
  prev.clear();int unresolved=0;for(int i=0;i<(int)C.size();i++)if(!pass[i]){auto&x=C[i];prev.insert(x);if(!obstruction(x,cap,6)){unresolved++;failed=true;for(int a:x)cout<<a<<" ";cout<<"\n";}}
  cerr<<"level "<<k<<" cand "<<C.size()<<" bad "<<prev.size()<<" pass "<<C.size()-prev.size()<<" unresolved "<<unresolved<<" time "<<chrono::duration<double>(chrono::steady_clock::now()-t).count()<<"\n";if(prev.empty())break;
 }
 return failed||!prev.empty();
}
