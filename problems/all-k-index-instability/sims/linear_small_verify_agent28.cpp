// Independent literal verification of linear-family certificates.
// Matrix enumeration by invertibility via row elimination; products and translates
// checked directly, no random search, differences or greedy covering used.
#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <map>
#include <set>
#include <string>
#include <vector>
using namespace std;
using Mat=array<int,9>;
struct F{
 int q,p,f;vector<vector<int>> ad,mu;vector<int> neg,inv;
 F(int Q):q(Q),p(Q==4?2:Q==9?3:Q),f(Q==4||Q==9?2:1){ad.assign(q,vector<int>(q));mu=ad;neg.assign(q,-1);inv=neg;
  for(int a=0;a<q;++a)for(int b=0;b<q;++b){if(f==1){ad[a][b]=(a+b)%p;mu[a][b]=a*b%p;}else{vector<int>x={a%p,a/p},y={b%p,b/p},z(3);for(int i=0;i<2;++i)for(int j=0;j<2;++j)z[i+j]=(z[i+j]+x[i]*y[j])%p;z[0]=(z[0]+(p-1)*z[2])%p;if(q==4)z[1]=(z[1]+z[2])%p;mu[a][b]=z[0]+p*z[1];ad[a][b]=(x[0]+y[0])%p+p*((x[1]+y[1])%p);}if(ad[a][b]==0)neg[a]=b;if(mu[a][b]==1)inv[a]=b;}
  for(int i=1;i<q;++i){auto row=mu[i];sort(row.begin(),row.end());for(int j=0;j<q;++j)assert(row[j]==j);}
 }
};
struct G{
 int q,d,sz,n,e;bool pgl;F f;vector<Mat> g;vector<int> ids;
 Mat normal(Mat a)const{if(!pgl)return a;int i=0;while(i<sz&&!a[i])++i;assert(i<sz);int c=f.inv[a[i]];for(int j=0;j<sz;++j)a[j]=f.mu[a[j]][c];return a;}
 int code(Mat a)const{int v=0;for(int i=0;i<sz;++i)v=v*q+a[i];return v;}
 bool invertible(Mat a)const{for(int j=0;j<d;++j){int i=j;while(i<d&&!a[i*d+j])++i;if(i==d)return false;for(int k=0;k<d;++k)swap(a[i*d+k],a[j*d+k]);int c=f.inv[a[j*d+j]];for(int i2=j+1;i2<d;++i2){int t=f.neg[f.mu[a[i2*d+j]][c]];for(int k=j;k<d;++k)a[i2*d+k]=f.ad[a[i2*d+k]][f.mu[t][a[j*d+k]]];}}return true;}
 G(int Q,int D,bool P):q(Q),d(D),sz(d*d),pgl(P),f(q){int L=1;for(int i=0;i<sz;++i)L*=q;ids.assign(L,-1);for(int v=1;v<L;++v){int y=v;Mat a{};for(int i=sz-1;i>=0;--i){a[i]=y%q;y/=q;}if(pgl&&normal(a)!=a)continue;if(!invertible(a))continue;ids[v]=g.size();g.push_back(a);}n=g.size();Mat I{};for(int i=0;i<d;++i)I[i*d+i]=1;e=ids[code(I)];assert(e>=0);}
 int mul(int x,int y)const{assert(0<=x&&x<n&&0<=y&&y<n);Mat c{};for(int i=0;i<d;++i)for(int j=0;j<d;++j)for(int k=0;k<d;++k)c[i*d+j]=f.ad[c[i*d+j]][f.mu[g[x][i*d+k]][g[y][k*d+j]]];int z=ids[code(normal(c))];assert(z>=0);return z;}
 void check(const vector<int>&a,const vector<int>&b,bool maximal=true)const{vector<char> hit(n);for(int x:a)for(int y:b){int z=mul(x,y);assert(!hit[z]);hit[z]=1;}if(maximal)for(int y=0;y<n;++y){bool yes=false;for(int x:a)if(hit[mul(x,y)]){yes=true;break;}assert(yes);}}
};
vector<int> readvec(istream&in){int n;in>>n;assert(in&&n>0);vector<int>v(n);for(int &x:v)in>>x;assert(in);return v;}
void header(string t,int q,int k,string kind){string T,K;int Q,N,trial;cin>>T>>Q>>N>>K>>trial;assert(cin&&T==t&&Q==q&&N==k&&K==kind&&0<=trial&&trial<1000);}
int main(int argc,char**argv){assert(argc==3);string type=argv[1];int q=stoi(argv[2]),d=type=="P3"?3:2;G group(q,d,type!="G2");map<pair<string,int>,pair<int,int>> spec={{{"P2",7},{336,40}},{{"P2",9},{720,40}},{{"G2",4},{180,60}},{{"P3",3},{5616,280}},{{"P3",4},{60480,960}}};auto [n,K]=spec.at({type,q});assert(group.n==n);auto mul=[&](int a,int b){return group.mul(a,b);};int e=group.e;
 if(type!="G2"){header(type,q,K,"bridge");auto a=readvec(cin),b=readvec(cin),c=readvec(cin),B3=readvec(cin);int h,t,cyclic;cin>>h>>t>>cyclic;assert(cin&&a.size()==size_t(K)&&b.size()==2&&c.size()>2&&B3.size()==3&&(cyclic==0||cyclic==1));int h2=mul(h,h);vector<int> H;set<int> steps;if(cyclic){int h3=mul(h2,h),h4=mul(h3,h),h5=mul(h4,h);assert(mul(h5,h)==e&&h2!=e&&h3!=e&&t==h3);H={e,h,h2,h3,h4,h5};steps={h,h5};assert(B3==vector<int>({e,h2,h4}));}else{assert(mul(h2,h)==e&&h!=e&&mul(t,t)==e&&t!=e&&mul(mul(t,h),t)==h2);H={e,h,h2,t,mul(h,t),mul(h2,t)};steps={mul(h,t),mul(h2,t)};assert(B3==vector<int>({e,h,h2}));}
 assert(set<int>(H.begin(),H.end()).size()==6&&b==vector<int>({e,t}));group.check(a,b);group.check(a,c);group.check(a,B3,false);
 // Each occupied coset contains exactly one permitted local pair, which ensures
 // it can be extended to full occupancy of all remaining cosets.
 map<int,vector<int>> blocks;for(int x:a){int m=n;for(int y:H)m=min(m,mul(x,y));blocks[m].push_back(x);}for(auto &[m,v]:blocks){assert(v.size()==2);bool valid=false;for(int s:steps)if(mul(v[0],s)==v[1])valid=true;assert(valid);}
 cerr<<"BRIDGE INDEPENDENT PASS "<<type<<' '<<q<<" K="<<K<<'\n';}
 int first=(type=="P3"&&q==4)?961:2,last=type=="G2"?K:K-1;for(int k=first;k<=last;++k){header(type,q,k,"gap");auto a=readvec(cin),b=readvec(cin),c=readvec(cin);assert(a.size()==size_t(k)&&b.size()!=c.size());group.check(a,b);group.check(a,c);}string extra;assert(!(cin>>extra));cerr<<"GAP INDEPENDENT PASS "<<type<<' '<<q<<' '<<first<<".."<<last<<'\n';
}
