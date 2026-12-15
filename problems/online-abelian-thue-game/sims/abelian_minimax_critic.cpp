#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <unordered_map>
#include <vector>
using U=uint64_t;
constexpr int MAXN=21;
constexpr U units= (1ULL<<0)|(1ULL<<6)|(1ULL<<12)|(1ULL<<18)|(1ULL<<24)|(1ULL<<30)|(1ULL<<36);
int len(U w){return w?(64-__builtin_clzll(w)+2)/3:0;}
int canon_digit(int x, int *map, int &k){if(!map[x])map[x]=++k;return map[x];}
U canonical(U w,int n){int a[8]={},b[8]={},ka=0,kb=0;U f=0,r=0;for(int i=0;i<n;++i){f|=U(canon_digit((w>>(3*i))&7,a,ka))<<(3*i);r|=U(canon_digit((w>>(3*(n-1-i)))&7,b,kb))<<(3*i);}return std::min(f,r);}
U insert(U w,int p,int x){U mask=(1ULL<<(3*p))-1;return (w&mask)|(U(x)<<(3*p))|((w&~mask)<<3);}
// Returns exact set of blocked letters for all gaps of a safe word.
std::array<unsigned,MAXN+1> blocked(U w,int n){U P[MAXN+1]={};for(int i=0;i<n;++i)P[i+1]=P[i]+(1ULL<<(6*(((w>>(3*i))&7)-1)));unsigned gaps[7]={};auto add=[&](U delta,int lo,int hi){if(delta && !(delta&(delta-1)) && (delta&units)){int c=__builtin_ctzll(delta)/6;gaps[c]|=((1u<<(hi-lo+1))-1)<<lo;}};for(int k=1;2*k-1<=n;++k)for(int s=0;s+2*k-1<=n;++s){int e=s+2*k-1;add(P[e]+P[s]-2*P[s+k-1],s,s+k-1);add(2*P[s+k]-P[e]-P[s],s+k,e);}std::array<unsigned,MAXN+1> out{};for(int x=0;x<7;++x)for(unsigned g=gaps[x];g;g&=g-1)out[__builtin_ctz(g)]|=1u<<x;return out;}
bool slow_bad(U w,int n){int a[MAXN];for(int i=0;i<n;++i)a[i]=(w>>(3*i))&7;for(int k=1;2*k<=n;++k)for(int i=0;i+2*k<=n;++i){int d[8]={};for(int j=0;j<k;++j){d[a[i+j]]++;d[a[i+k+j]]--;}bool eq=true;for(int x=1;x<=7;++x)if(d[x])eq=false;if(eq)return true;}return false;}
struct Replies{int gap;unsigned mask;int count;};
struct Game{
 std::array<std::unordered_map<U,int8_t>,8> memo;
 unsigned long long calls=0,separator=0;
 bool use_sep=true;
 bool survive(U w,int n,int q,int h){++calls;if(h==0)return true;if(q==0)return false;int counts[8]={};int used=0;for(int i=0;i<n;++i)++counts[(w>>(3*i))&7];for(int x=1;x<=q;++x)used+=counts[x]>0;if(used+h<=q)return true;auto &M=memo[q];auto it=M.find(w);if(it!=M.end()){int s=it->second;if(s>0&&s>=h)return true;if(s<0&&-s<=h)return false;}
 // Freeze all occurrences of one unique color; both subgames must survive.
 if(use_sep && h>=2){for(int x=1;x<=q;++x)if(counts[x]==1){int pos=0;while(((w>>(3*pos))&7)!=unsigned(x))++pos;int l=pos,r=n-pos-1;U left=canonical(w&((1ULL<<(3*l))-1),l),right=canonical(w>>(3*(pos+1)),r);if(l<r){std::swap(l,r);std::swap(left,right);}if(survive(left,l,q-1,h)&&survive(right,r,q-1,h)){++separator;M[w]=h;return true;}}}
 auto bad=blocked(w,n);unsigned options=(1u<<std::min(q,used+1))-1;std::array<Replies,MAXN+1> reps;for(int p=0;p<=n;++p){unsigned mask=options&~bad[p];if(!mask){M[w]=-1;return false;}reps[p]={p,mask,__builtin_popcount(mask)};}
 std::sort(reps.begin(),reps.begin()+n+1,[](const Replies&a,const Replies&b){if(a.count!=b.count)return a.count<b.count;return a.gap<b.gap;});
 for(int i=0;i<=n;++i){auto [p,mask,k]=reps[i];bool ok=false; // Prefer existing symbols, preserving fresh reserve.
  for(unsigned g=mask;g;g&=g-1){int x=__builtin_ctz(g)+1;U v=canonical(insert(w,p,x),n+1);if(survive(v,n+1,q,h-1)){ok=true;break;}}
  if(!ok){M[w]=-h;return false;}
 }
 M[w]=h;return true;
 }
 size_t size(){size_t s=0;for(auto &m:memo)s+=m.size();return s;}
};
void verify_blocked(U w,int n,int q,int maxn,long long &count){auto B=blocked(w,n);++count;for(int p=0;p<=n;++p)for(int x=1;x<=q;++x){U v=insert(w,p,x);bool b=(B[p]>>(x-1))&1;if(b!=slow_bad(v,n+1)){std::cerr<<"mismatch\n";std::abort();}}if(n==maxn)return;for(int x=1;x<=q;++x){U v=insert(w,n,x);if(!slow_bad(v,n+1))verify_blocked(v,n+1,q,maxn,count);}}
int main(int argc,char**argv){if(argc==2&&std::string(argv[1])=="test"){long long count=0;verify_blocked(0,0,4,8,count);std::cout<<"blocked-mask exhaustive safe words: "<<count<<" PASS\n";return 0;}if(argc<3)return 2;int q=atoi(argv[1]),maxh=atoi(argv[2]),minh=argc>3?atoi(argv[3]):1;if(q<1||q>7||maxh>MAXN||minh<1||minh>maxh)return 2;Game G;if(argc>4)G.use_sep=false;auto start=std::chrono::steady_clock::now();for(int h=minh;h<=maxh;++h){bool a=G.survive(0,0,q,h);std::cout<<q<<" "<<h<<" survive="<<a<<" states="<<G.size()<<" calls="<<G.calls<<" separators="<<G.separator<<" secs="<<std::chrono::duration<double>(std::chrono::steady_clock::now()-start).count()<<std::endl;if(!a)break;}}
