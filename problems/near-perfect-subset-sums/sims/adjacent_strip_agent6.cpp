// Exact, baseline-independent cyclic marginal certificates.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std;
using I=int64_t; using P=vector<int>;
struct F {int p,w,q; vector<int> inv,phase;
 F(int pp,int qq):p(pp),q(qq){assert(p>2&&(p-1)%q==0); for(int d=2;(I)d*d<=p;d++) assert(p%d);for(int a=2;;a++){w=pw(a,(p-1)/q);if(w!=1)break;}assert(pw(w,q)==1);for(int j=0;j<q;j++)phase.push_back(pw(w,j));if(p<100000){inv.resize(p);inv[1]=1;for(int a=2;a<p;a++)inv[a]=norm(-I(p/a)*inv[p%a]);}}
 int norm(I x)const{x%=p;return x<0?x+p:x;}
 int mul(int a,int b)const{return norm((I)a*b);}
 int pw(int a,int n)const{int v=1;for(;n;n>>=1,a=mul(a,a))if(n&1)v=mul(v,a);return v;}
 int inverse(int a)const{assert(a);return inv.empty()?pw(a,p-2):inv[a];}
 void add(P&dp,int a,int len)const{for(int j=len;j>=1;j--)dp[j]=norm((I)dp[j]+(I)dp[j-1]*a);}
};
int q,k,m,h,s,deg; vector<int> ns; vector<vector<int>> weights1,weights2;
uint64_t total,canonical,analytic,second,fail;
F *f1,*f2;
void trim(P&a){while(!a.empty()&&!a.back())a.pop_back();}
P times(const F&f,P a,int c){P b(a.size()+1);for(int j=0;j<(int)a.size();j++){b[j]=f.norm((I)b[j]+(I)a[j]*c);b[j+1]=f.norm((I)b[j+1]+a[j]);}return b;}
P rem(const F&f,P a,const P&b){int inv=f.inverse(b.back());while(!a.empty()&&a.size()>=b.size()){int d=a.size()-b.size(),v=f.mul(a.back(),inv);for(int j=0;j<(int)b.size();j++)a[d+j]=f.norm((I)a[d+j]-(I)v*b[j]);trim(a);}return a;}
P gcd(const F&f,P a,P b){trim(a);trim(b);while(!b.empty()){P c=rem(f,a,b);a=move(b);b=move(c);}return a;}
vector<P> prep(const F&f){vector<P> out;for(int l=0;l<k;l++){int d=(k&1)?abs(l-s):max(s-1-l,l-s);P a={1};for(int i=0;i<d;i++)a=times(f,a,-i);for(int i=d+1+(!(k&1));i<=s;i++)a=times(f,a,i);assert(a.size()==deg+1);out.push_back(a);}return out;}
P poly(const F&f,const vector<P>&weights,const P&dp){P a(deg+1);for(int l=0;l<k;l++)for(int j=0;j<=deg;j++)a[j]=f.norm((I)a[j]+(I)dp[h+q*l]*weights[l][j]);return a;}
// All translated profiles with first coordinate zero occur in the enumeration.
// A nonzero slope is invertible modulo q; translations and slopes preserve
// simultaneous character-coefficient vanishing, for every baseline.
bool representative(){for(int b=0;b<q;b++)if(!ns[b])for(int a=1;a<q;a++)for(int i=1;i<q;i++){int v=ns[(b+a*i)%q];if(v<ns[i])return false;if(v>ns[i])break;}return true;}
bool easy(){int zeros=count(ns.begin(),ns.end(),0);if(zeros==q-1)return true;return zeros==1 && all_of(ns.begin()+1,ns.end(),[&](int a){return a==ns[1];});}
P build(const F&f,int t){P x(m+1);x[0]=1;int n=0;for(int j=1;j<q;j++){int ph=f.phase[(t*j)%q];for(int z=0;z<ns[j];z++)f.add(x,ph,++n);}return x;}
bool excludes(const F&f,const vector<P>&weights,P g,int t0){for(int t=t0;t<q&&g.size()!=1;t++)g=gcd(f,g,poly(f,weights,build(f,t)));return g.size()==1;}
void rec(int i,int remn,int len,P a,P b){if(i==q-1){ns[i]=remn;++total;if(!representative())return;++canonical;if(easy()){++analytic;return;}for(int z=0;z<remn;z++){f1->add(a,f1->phase[i],len+z+1);f1->add(b,f1->phase[(2*i)%q],len+z+1);}auto g=gcd(*f1,poly(*f1,weights1,a),poly(*f1,weights1,b));if(excludes(*f1,weights1,g,3))return;++second;if(excludes(*f2,weights2,{},1))return;++fail;cout<<"FAIL ";for(int v:ns)cout<<v<<",";cout<<endl;return;}int pa=f1->phase[i],pb=f1->phase[2*i%q];for(int n=0;n<=remn;n++){ns[i]=n;rec(i+1,remn-n,len+n,a,b);if(n<remn){f1->add(a,pa,len+n+1);f1->add(b,pb,len+n+1);}}}
int main(int argc,char**argv){assert(argc==4);q=atoi(argv[1]);int lo=atoi(argv[2]),hi=atoi(argv[3]);assert(q==5||q==7);F ff1(q==5?101:127,q),ff2(q==5?1000000021:1000000009,q);f1=&ff1;f2=&ff2;cout<<"q="<<q<<" p1="<<f1->p<<" w1="<<f1->w<<" p2="<<f2->p<<" w2="<<f2->w<<endl;for(k=lo;k<=hi;k++){m=q*k;h=(q-1)/2;s=k/2;deg=(k-1)/2;weights1=prep(*f1);weights2=prep(*f2);ns.assign(q,0);P a(m+1),b(m+1);a[0]=b[0]=1;total=canonical=analytic=second=fail=0;rec(1,m,0,a,b);cout<<"k="<<k<<" total="<<total<<" canonical="<<canonical<<" analytic="<<analytic<<" second="<<second<<" fail="<<fail<<endl;}}
