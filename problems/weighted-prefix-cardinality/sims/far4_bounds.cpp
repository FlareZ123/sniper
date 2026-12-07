#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <set>
#include <vector>
using namespace std;using U=uint64_t;using I=__int128_t;
constexpr int MAXT=9,MAXA=4*MAXT,D=4;
using Poly=array<U,MAXA+1>;using Series=array<Poly,MAXT+1>;using H=array<int,8>;
struct Var{int a,b,c;}; vector<Var> vars;
struct Param{I K;array<I,8> low;vector<I>w;vector<int> order;};vector<Param> params;
Series cap{};int T,S,m,j;
int choose(int n,int k){if(k<0||k>n)return 0;int a=1;for(int i=1;i<=k;i++)a=a*(n-i+1)/i;return a;}
int pow3(int k){int r=1;for(int i=0;i<k;i++)r*=3;return r;}
int g(int r,int k){if(k<0)return 0;if(!r)return pow3(k);int n=0;for(int v=0;v<=k;v++)n+=choose(v+r-1,r-1)*pow3(k-v);return n;}
int cost(int i,int j,int k){return i<j?g(j-i,k):(1<<(i-j))*g(0,k-i+j);}
I powi(I a,int b){assert(b>=0);I r=1;while(b--)r*=a;return r;}
void initcap(){array<Poly,5>dp{};for(int u=0;u<=4;u++)dp[u][u]=1;cap[0][0]=1;for(int b=1;b<=T;b++){for(int u=0;u<=4;u++)for(int a=0;a<=4*b;a++)for(int q=0;q<=4-u;q++)cap[b][a+q]+=dp[u][a];if(b==T)break;array<Poly,5>next{};for(int u=0;u<=4;u++)for(int a=0;a<=4*b;a++)if(dp[u][a])for(int g=0;g<=8-u;g++)next[max(0,u+g-4)][a+g]+=dp[u][a];dp=next;}}
int ext(int i,int t){if(m>S)return choose(i+t,i);int r=0;for(int k=0;k<=t;k++)if(i>1)r+=choose(k+i-2,i-2)*min(t-k+1,m);else if(k==0)r=min(t+1,m);return r;}
int cumul(int i,int t){if(i==1)return min(m,choose(t+2,2));int r=0;for(int k=0;k<=t;k++)r+=choose(k+i-2,i-2)*min(m,choose(t-k+2,2));return r;}
struct Constraint{I K;vector<I>w;};
bool fractional(I K,const vector<I>&w,const vector<int>&u,int B,const vector<int>* ord=nullptr){if(K<0)return true;vector<int> o;if(!ord){for(int k=0;k<(int)vars.size();k++)o.push_back(k);sort(o.begin(),o.end(),[&](int a,int b){if(!w[a]||!w[b])return w[a]==0&&w[b]!=0;return I(vars[a].c)*w[b]>I(vars[b].c)*w[a];});ord=&o;}int val=0;for(int k:*ord){I q=I(u[k])*w[k];if(q>K)return I(val)*w[k]+I(vars[k].c)*K<I(B+1)*w[k];K-=q;val+=u[k]*vars[k].c;}return val<=B;}
U get(const Series& G,int b,int a){if(b<0||a<0||b>T||a>4*b)return 0;return G[b][a];}
// At fixed low profile the free concatenation series G0=1/(1-F0-z^m).
bool build(const H&h,Series&G){G={};G[0][0]=1;for(int b=1;b<=T;b++)for(int a=0;a<=4*b;a++){U q=(m<=S?get(G,b-m,a):0);for(int t=1;t<=2;t++)for(int i=1;i<=4;i++)q+=U(h[(t-1)*4+i-1])*get(G,b-t,a-i);if(q>cap[b][a])return false;G[b][a]=q;}return true;}
Series square(const Series&G){Series W{};for(int b=0;b<=T;b++)for(int k=0;k<=b;k++)for(int i=0;i<=4*k;i++)if(G[k][i])for(int a=0;a<=4*(b-k);a++)if(G[b-k][a])W[b][i+a]+=G[k][i]*G[b-k][a];return W;}
// Use signed differences only where the underlying coefficient is known nonnegative.
I mul1(const Series&G,int b,int a){return I(get(G,b,a))-I(get(G,b-m,a));}
I mul2cum(const Series&G,int b,int a){I n=0;for(int k=0;k<=b;k++)n+=I(get(G,k,a))-2*I(get(G,k-m,a))+I(get(G,k-2*m,a));return n;}
int main(int argc,char**argv){assert(argc==7);j=stoi(argv[1]);S=stoi(argv[2]);m=stoi(argv[3]);T=stoi(argv[4]);assert(S>=3&&S<=4&&m>=3&&m<=S+1&&T>=S&&T<=MAXT);initcap();ifstream in(argv[5]);set<H> down;H h{};while(in>>h[0]>>h[1]>>h[2]>>h[3]>>h[4]>>h[5]>>h[6]>>h[7]){auto f=[&](auto&&self,int g,H v)->void{if(g==8){down.insert(v);return;}for(v[g]=0;v[g]<=h[g];v[g]++)self(self,g+1,v);};f(f,0,H{});}assert(down.size()==27754);
 for(int t=3;t<=S;t++)for(int i=1;i<=4;i++)if(cost(i,j,S-t))vars.push_back({i,t,cost(i,j,S-t)});
 ifstream pin(argv[6]);int a,x,b,y;while(pin>>a>>x>>b>>y){Param p;I D=powi(x,4)*powi(y,S);auto w=[&](int i,int t){return powi(a,i)*powi(x,4-i)*powi(b,t)*powi(y,S-t);};p.K=D-(m<=S?w(0,m):0);for(int t=1;t<=2;t++)for(int i=1;i<=4;i++)p.low[(t-1)*4+i-1]=w(i,t);for(auto v:vars)p.w.push_back(w(v.a,v.b));for(int k=0;k<(int)vars.size();k++)p.order.push_back(k);sort(p.order.begin(),p.order.end(),[&](int a,int b){return I(vars[a].c)*p.w[b]>I(vars[b].c)*p.w[a];});params.push_back(p);}assert(params.size()==123);
 int ninvalid=0,nsimple=0,ncap=0,nkraft=0,nbad=0;for(auto h:down){int B=g(j,S)-g(j,S-m);for(int t=1;t<=2;t++)for(int i=1;i<=4;i++)B-=cost(i,j,S-t)*h[(t-1)*4+i-1];Series G;if(!build(h,G)){++ninvalid;continue;}Series W=square(G);vector<Constraint> constraints;vector<int>u;for(auto v:vars)u.push_back(ext(v.a,v.b));bool invalid=false;
 auto add=[&](I K,vector<I>w){if(K<0){invalid=true;return;}bool positive=false;for(int k=0;k<(int)w.size();k++){assert(w[k]>=0);if(w[k]){positive=true;u[k]=min<I>(u[k],K/w[k]);}}if(positive)constraints.push_back({K,move(w)});};
 for(int b=3;b<=T;b++)for(int a=0;a<=4*b;a++){vector<I>w;for(auto v:vars)w.push_back(get(W,b-v.b,a-v.a));add(I(cap[b][a])-G[b][a],move(w));}
 if(m<=S){for(int b=0;b<=T;b++)for(int a=1;a<=4;a++){vector<I>w1,w2;for(auto v:vars){w1.push_back(mul1(W,b-v.b,a-v.a));w2.push_back(mul2cum(W,b-v.b,a-v.a));}add(I(ext(a,b))-mul1(G,b,a),move(w1));add(I(cumul(a,b))-mul2cum(G,b,a),move(w2));}}
 if(invalid){++ninvalid;continue;}int uc=0;for(int k=0;k<(int)u.size();k++)uc+=u[k]*vars[k].c;if(uc<=B){++nsimple;continue;}bool ok=false;for(auto&p:params){I K=p.K;for(int i=0;i<8;i++)K-=p.low[i]*h[i];if(fractional(K,p.w,u,B,&p.order)){ok=true;break;}}if(ok){++nkraft;continue;}
 for(auto&c:constraints)if(fractional(c.K,c.w,u,B)){ok=true;break;}if(ok){++ncap;continue;}
 ++nbad;for(int v:h)cout<<v<<" ";cout<<B+1<<"\n";
 }cerr<<"j="<<j<<" S="<<S<<" m="<<m<<" T="<<T<<" invalid="<<ninvalid<<" simple="<<nsimple<<" kraft="<<nkraft<<" cap="<<ncap<<" bad="<<nbad<<"\n";
}
