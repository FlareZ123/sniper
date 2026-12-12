// Exact canonical forms by equitable refinement + exhaustive individualization.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <unordered_set>
#include <vector>
using namespace std;using U=uint64_t;using G=array<unsigned,10>;
int pc(unsigned a){return __builtin_popcount(a);}int ct(unsigned a){return __builtin_ctz(a);}
struct Part{array<unsigned,10>b{};int n=0;};
Part refine(const G&g,Part p){for(;;){Part z;for(int j=0;j<p.n;j++){unsigned cell=p.b[j];if(pc(cell)==1){z.b[z.n++]=cell;continue;}array<pair<U,unsigned>,10> a{};int n=0;for(unsigned v=cell;v;v&=v-1){int i=ct(v);U key=0;for(int k=0;k<p.n;k++)key=(key<<4)|pc(g[i]&p.b[k]);a[n++]={key,1u<<i};}sort(a.begin(),a.begin()+n);for(int k=0;k<n;){int l=k+1;unsigned mask=a[k].second;while(l<n&&a[l].first==a[k].first)mask|=a[l++].second;z.b[z.n++]=mask;k=l;}}if(z.n==p.n)return z;p=z;}}
U encode(const G&g,const Part&p){U code=0;for(int i=0;i<p.n;i++)for(int j=i+1;j<p.n;j++)code=(code<<1)|bool(g[ct(p.b[i])]&p.b[j]);return code;}
U canonrec(const G&g,Part p,int q){p=refine(g,p);if(p.n==q)return encode(g,p);int k=-1,m=11;for(int i=0;i<p.n;i++){int t=pc(p.b[i]);if(t>1&&t<m){m=t;k=i;}}assert(k>=0);U best=~U(0);unsigned tested=0;for(unsigned b=p.b[k];b;b&=b-1){int v=ct(b);bool twin=false;for(unsigned x=tested;x;x&=x-1){int w=ct(x);if(((g[v]^g[w])&~((1u<<v)|(1u<<w)))==0){twin=true;break;}}if(twin)continue;tested|=1u<<v;Part z;for(int i=0;i<p.n;i++)if(i==k){z.b[z.n++]=1u<<v;z.b[z.n++]=p.b[k]^(1u<<v);}else z.b[z.n++]=p.b[i];best=min(best,canonrec(g,z,q));}assert(best!=~U(0));return best;}
U canon(const G&g,int q){Part p;for(int d=0;d<q;d++){unsigned b=0;for(int i=0;i<q;i++)if(pc(g[i])==d)b|=1u<<i;if(b)p.b[p.n++]=b;}return canonrec(g,p,q);}
G decode(U c,int q){G g{};int k=q*(q-1)/2;for(int i=0;i<q;i++)for(int j=i+1;j<q;j++)if((c>>--k)&1){g[i]|=1u<<j;g[j]|=1u<<i;}return g;}
bool con(const G&g,int q,int skip=-1){unsigned all=(1u<<q)-1;if(skip>=0)all&=~(1u<<skip);unsigned s=all&-all,queue=s;while(queue){int i=ct(queue);queue&=queue-1;unsigned a=g[i]&all&~s;s|=a;queue|=a;}return s==all;}
bool bicon(const G&g,int q){for(int i=0;i<q;i++)if(pc(g[i])<2)return false;if(!con(g,q))return false;for(int i=0;i<q;i++)if(!con(g,q,i))return false;return true;}
int main(int argc,char**argv){assert(argc==2);string dir=argv[1];ifstream in(dir+"g9.txt");assert(in);unordered_set<U> s9;s9.reserve(300000);G g{};long long n=0;while(in>>g[0]){for(int i=1;i<9;i++)in>>g[i];U c=canon(g,9);s9.insert(c);n++;}assert(n==605107);cerr<<"q9 candidates "<<n<<" distinct "<<s9.size()<<endl;assert(s9.size()==274668);vector<U> v9(s9.begin(),s9.end());sort(v9.begin(),v9.end());unordered_set<U> s10;s10.reserve(10000000);ofstream out(dir+"g10bicon.bin",ios::binary);assert(out);long long cand=0,bi=0;int ix=0;for(U c:v9){G h=decode(c,9);int mn=9;for(int i=0;i<9;i++)mn=min(mn,pc(h[i]));for(unsigned mask=0;mask<512;mask++){int p=pc(mask);if(p>mn+1)continue;bool ok=true;for(int i=0;i<9;i++)if(pc(h[i])+((mask>>i)&1)<p){ok=false;break;}if(!ok)continue;cand++;G a{};for(int i=0;i<9;i++)a[i]=1023u^(1u<<i)^(h[i]|(((mask>>i)&1)<<9));a[9]=511u^mask;if(!bicon(a,10))continue;bi++;U f=canon(a,10);if(s10.insert(f).second)out.write(reinterpret_cast<const char*>(&f),sizeof f);}if(++ix%10000==0)cerr<<"remainders "<<ix<<" candidates "<<cand<<" bicon "<<bi<<" distinct "<<s10.size()<<endl;}cerr<<"FINAL remainders "<<ix<<" candidates "<<cand<<" bicon "<<bi<<" distinct "<<s10.size()<<endl;assert(ix==274668&&cand==23650063&&bi==18744438&&s10.size()==9743542&&out);}
