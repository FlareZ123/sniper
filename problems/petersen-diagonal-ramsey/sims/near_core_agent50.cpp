#include <bits/stdc++.h>
using namespace std; using U=uint32_t;
const int NMAX=30; int n; U a[NMAX],p[10],f; int m[10]; long long nodes;
void init(){for(int i=0;i<5;i++){int j=(i+1)%5;p[i]|=1u<<j;p[j]|=1u<<i;j=(i+2)%5+5;p[i+5]|=1u<<j;p[j]|=1u<<(i+5);p[i]|=1u<<(i+5);p[i+5]|=1u<<i;}}
bool dfs(U used,U done){++nodes;if(done==1023)return true;int v=-1,bc=99,bd=-1;U b=0;for(int i=0;i<10;i++)if(!(done>>i&1)){U c=f&~used,q=p[i]&done;if(m[0]<0)q&=~1u;int d=__builtin_popcount(q);while(q){int j=__builtin_ctz(q);q&=q-1;c&=a[m[j]];}int z=__builtin_popcount(c);if(!z)return false;if(z<bc||(z==bc&&d>bd)){v=i;b=c;bc=z;bd=d;}}while(b){int x=__builtin_ctz(b);b&=b-1;m[v]=x;if(dfs(used|(1u<<x),done|(1u<<v)))return true;}return false;}
bool has(){m[0]=0;return dfs(0,0);}void comp(){for(int i=0;i<n;i++)a[i]^=f^(1u<<i);}void edge(int i,int j){a[i]|=1u<<j;a[j]|=1u<<i;}
vector<U> forbidden(){vector<U>h;for(int x=0;x<n;x++)for(int y=x+1;y<n;y++)for(int z=y+1;z<n;z++){int v[3]={x,y,z};bool yes=false;do{m[0]=-1;m[1]=v[0];m[4]=v[1];m[5]=v[2];if(dfs((1u<<x)|(1u<<y)|(1u<<z),1u|2u|16u|32u)){yes=true;break;}}while(next_permutation(v,v+3));if(yes)h.push_back((1u<<x)|(1u<<y)|(1u<<z));}return h;}
vector<int> s,g;int n0;void p4(){n0=n=accumulate(s.begin(),s.end(),0);f=(1u<<n)-1;fill(a,a+NMAX,0);g.clear();for(int i=0;i<4;i++)for(int j=0;j<s[i];j++)g.push_back(i);for(int i=0;i<n;i++)for(int j=i+1;j<n;j++){int x=g[i],y=g[j];if(y-x==1||(x==y&&(x==0||x==3)))edge(i,j);}}
string cnt(U x){string t;int k=0;for(int g=0;g<4;g++){t+=char('0'+__builtin_popcount(x>>k&((1u<<s[g])-1)));k+=s[g];}return t;}
vector<U> allowed(){p4();assert(!has());auto r=forbidden();comp();assert(!has());auto b=forbidden();vector<char>R(1u<<n),B(1u<<n);for(auto x:r)R[x]=1;for(auto x:b)B[x]=1;for(int j=0;j<n;j++)for(U x=0;x<(1u<<n);x++)if(x>>j&1){R[x]|=R[x^(1u<<j)];B[x]|=B[x^(1u<<j)];}vector<U>v;map<string,int>h;for(U x=0;x<(1u<<n);x++)if(!R[x]&&!B[f^x]){h[cnt(x)]++;v.push_back(x);}cout<<"parts ";for(int x:s)cout<<x;cout<<" forbidden "<<r.size()<<" "<<b.size()<<" allowed "<<v.size()<<" types "<<h.size()<<endl;for(auto [k,v]:h)cout<<"  "<<k<<" "<<v<<endl;return v;}
void add(const vector<U>&masks,int e){p4();n=n0+masks.size();f=(1u<<n)-1;for(int i=0;i<(int)masks.size();i++)for(int j=0;j<n0;j++)if(masks[i]>>j&1)edge(j,n0+i);int q=0;for(int i=0;i<(int)masks.size();i++)for(int j=i+1;j<(int)masks.size();j++,q++)if(e>>q&1)edge(n0+i,n0+j);}
bool fixed(int t,int k,U done,U used){if(t==k)return dfs(used,done);int x=n0+t;for(int i=1;i<10;i++)if(!(done>>i&1)){bool ok=true;U q=p[i]&done;while(q){int j=__builtin_ctz(q);q&=q-1;if(!(a[x]>>m[j]&1)){ok=false;break;}}if(!ok)continue;m[i]=x;if(fixed(t+1,k,done|(1u<<i),used|(1u<<x)))return true;}return false;}
bool has_all(int k){m[0]=n0;return fixed(1,k,1,1u<<n0);}
bool good(const vector<U>&masks,int e){add(masks,e);if(has_all(masks.size()))return false;comp();return !has_all(masks.size());}
// pair orbit under arbitrary permutations within each core group; order of masks kept.
uint64_t key(U x,U y){uint64_t z=0;int pos=0;for(int j=0;j<4;j++){U mask=(1u<<s[j])-1,xx=x>>pos&mask,yy=y>>pos&mask;z=(z<<3)|__builtin_popcount(xx);z=(z<<3)|__builtin_popcount(yy);z=(z<<3)|__builtin_popcount(xx&yy);pos+=s[j];}return z;}

struct Ext {array<int,8> m{}; unsigned e=0; bool operator==(const Ext&b)const{return m==b.m&&e==b.e;}};
struct Hash {size_t operator()(const Ext&x)const{uint64_t h=1469598103934665603ull;for(int z:x.m){h^=z+1;h*=1099511628211ull;}h^=x.e;h*=1099511628211ull;return h;}};
int bit(int k,int i,int j){return i*(2*k-i-1)/2+j-i-1;}
Ext omit(const Ext&x,int k,int o){Ext y;int a=0;for(int i=0;i<k;i++)if(i!=o)y.m[a++]=x.m[i];int b=0;for(int i=0;i<k;i++)if(i!=o)for(int j=i+1;j<k;j++)if(j!=o)y.e|=((x.e>>bit(k,i,j))&1u)<<b++;return y;}
int main(int argc,char**argv){init();s={5,5,5,4};if(argc>=5)for(int j=0;j<4;j++)s[j]=atoi(argv[j+1]);int target=argc==6?atoi(argv[5]):21;assert(all_of(s.begin(),s.end(),[](int x){return x>=1&&x<=5;}));int order=accumulate(s.begin(),s.end(),0);assert(target-order>=2&&target-order<=8&&target<NMAX);auto v=allowed();int k=v.size(),maxlevel=target-n0;vector<vector<unsigned char>> E(k,vector<unsigned char>(k));long long pairs=0;unordered_map<uint64_t,int> cache;vector<Ext> prev;for(int i=0;i<k;i++)for(int j=i;j<k;j++){auto z=min(key(v[i],v[j]),key(v[j],v[i]));auto it=cache.find(z);int e0;if(it==cache.end()){e0=0;for(int e=0;e<2;e++)if(good({v[i],v[j]},e))e0|=1<<e;cache[z]=e0;}else e0=it->second;E[i][j]=E[j][i]=e0;for(int e=0;e<2;e++)if(e0>>e&1){Ext x;x.m[0]=i;x.m[1]=j;x.e=e;prev.push_back(x);}}cout<<"level 2 survivors "<<prev.size()<<" orbits "<<cache.size()<<" nodes "<<nodes<<endl;
for(int l=3;l<=maxlevel;l++){
 unordered_set<Ext,Hash> lookup(prev.begin(),prev.end());vector<Ext> next;long long candidates=0;for(auto& x:prev)for(int h=x.m[l-2];h<k;h++){
  bool ok=true;for(int i=0;i<l-1;i++)if(!E[x.m[i]][h]){ok=false;break;}if(!ok)continue;
  Ext y=x;y.m[l-1]=h;unsigned base=0;for(int i=0;i<l-1;i++)for(int j=i+1;j<l-1;j++)base|=((x.e>>bit(l-1,i,j))&1u)<<bit(l,i,j);
  for(int es=0;es<(1<<(l-1));es++){
   bool ok=true;for(int i=0;i<l-1;i++)if(!(E[x.m[i]][h]>>(es>>i&1)&1)){ok=false;break;}if(!ok)continue;
   y.e=base;for(int i=0;i<l-1;i++)y.e|=((es>>i)&1u)<<bit(l,i,l-1);
   if(l>3){for(int i=0;i<l-1;i++)if(!lookup.count(omit(y,l,i))){ok=false;break;}}if(!ok)continue;
   ++candidates;vector<U> masks;for(int i=0;i<l;i++)masks.push_back(v[y.m[i]]);if(good(masks,y.e))next.push_back(y);
  }
 }
 cout<<"level "<<l<<" survivors "<<next.size()<<" candidates "<<candidates<<" nodes "<<nodes<<endl;
 prev=move(next);if(prev.empty())break;
}
if(prev.size()<=100){for(auto x:prev){cout<<"FINAL "<<x.e<<" masks ";for(int i=0;i<maxlevel;i++)cout<<v[x.m[i]]<<"("<<cnt(v[x.m[i]])<<") ";cout<<endl;}}
}
