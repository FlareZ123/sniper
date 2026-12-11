// Exact proof-certificate checker for all-order carousel rigidity, m=9,11.
// Build: g++ -std=c++17 -O3 verify_margin_iter42.cpp -o verify_margin_iter42
// Run:   ./verify_margin_iter42 margin_iter42.txt
// All rejection decisions have direct graph witnesses; no floating point or
// solver is trusted. The integer kernel formulas only locate witnesses.
#include <algorithm>
#include <array>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <map>
#include <set>
#include <sstream>
#include <stdexcept>
#include <string>
#include <vector>
using namespace std;
using I=int64_t; using Mask=uint32_t;
int m=0;
void req(bool p,const string&what){if(!p)throw runtime_error(what);}
int sg(I x){return (x>0)-(x<0);}
int signat(Mask p,int i){return (p>>i&1)?1:-1;}
int pop(Mask p){return __builtin_popcount(p);}
int margin(Mask p){return 2*pop(p)-m;}
Mask parse(const string&s,int n){req((int)s.size()==n,"wrong word size");Mask p=0;for(int i=0;i<n;i++){req(s[i]=='+'||s[i]=='-',"bad sign");if(s[i]=='+')p|=1u<<i;}return p;}
Mask canonical(Mask p){if(margin(p)<0){Mask q=0;for(int i=0;i<m;i++)if(!(p>>i&1))q|=1u<<(m-1-i);p=q;}Mask q=p;for(int j=1;j<m;j++){p=(p>>1)|((p&1)<<(m-1));q=min(q,p);}return q;}
int oldarc(int i,int j){if(i==j)return 0;return ((i+j)%2?-1:1)*(i<j?1:-1);}
vector<int> ids(Mask b,int n){req(b<(1u<<n),"bad support mask");vector<int>s;for(int i=0;i<n;i++)if(b>>i&1)s.push_back(i);return s;}
struct Host{int n;array<array<int,14>,14>A{};Host(int n):n(n){req(n<=14,"unsupported size");for(int i=0;i<m;i++)for(int j=0;j<m;j++)A[i][j]=oldarc(i,j);}void setrow(int x,Mask r){for(int i=0;i<x;i++){A[x][i]=signat(r,i);A[i][x]=-A[x][i];}}int a(int i,int j)const{return A[i][j];}};
struct Support{vector<int>s;vector<I>w;};
I payoff(const Host&h,int x,const Support&p){I z=0;for(int k=0;k<(int)p.s.size();k++)z+=h.a(x,p.s[k])*p.w[k];return z;}
bool positive(const Host&h,const Support&p){if(p.s.size()!=p.w.size()||p.s.empty()||p.s.size()%2!=1)return false;for(int k=0;k<(int)p.s.size();k++)if(p.w[k]<=0||p.s[k]<0||p.s[k]>=h.n||(k&&p.s[k]<=p.s[k-1]))return false;for(int i:p.s)if(payoff(h,i,p)!=0)return false;return true;}
int delta(const Host&h,const Support&p){req(positive(h,p),"not a positive support");int z=0;for(int i=0;i<h.n;i++)if(find(p.s.begin(),p.s.end(),i)==p.s.end()){int s=sg(payoff(h,i,p));req(s!=0,"zero exterior payoff");z+=s;}return z;}
// Signed old block has J_ij=+1 above diagonal. For even order J,
// solve J z=b by adjacent row differences and the first row.
vector<I> invJ(const vector<I>&b){int l=b.size();req(l%2==0,"odd inverse");if(!l)return {};vector<I>z(l);I t=0;for(int k=1;k<l;k++){z[k]=-z[k-1]+b[k-1]-b[k];t+=z[k];}t-=b[0];for(int k=0;k<l;k++)z[k]+=(k%2?-t:t);return z;}
// Locate a positive kernel on a subset of old carousel + up to 3 extras.
// Completeness of this routine is NOT needed: missing a witness makes the
// checker fail or forces it to use another actual witness. Every returned
// witness is tested directly by positive(), with original graph arcs.
Support locate(const Host&h,const vector<int>&s){
 int l=0;while(l<(int)s.size()&&s[l]<m)l++;int e=s.size()-l;req(e<=3,"too many extras");vector<I>cs(l);for(int k=0;k<l;k++)cs[k]=s[k]%2?-1:1;
 vector<vector<I>>b(e,vector<I>(l));for(int u=0;u<e;u++)for(int k=0;k<l;k++)b[u][k]=h.a(s[l+u],s[k])*cs[k];
 vector<I>w(s.size()),z(l);
 if(e==0){for(int k=0;k<l;k++)w[k]=(k%2?-1:1)*cs[k];if(w[0]<0)for(I&x:w)x=-x;}
 else if(e%2==1){vector<vector<I>>zz;for(auto&r:b)zz.push_back(invJ(r));if(e==1)w[l]=1;else{I D[3][3]{};for(int u=0;u<3;u++)for(int v=u+1;v<3;v++){D[u][v]=h.a(s[l+u],s[l+v]);for(int k=0;k<l;k++)D[u][v]+=b[u][k]*zz[v][k];D[v][u]=-D[u][v];}w[l]=D[1][2];w[l+1]=-D[0][2];w[l+2]=D[0][1];if(w[l]<0)for(int u=l;u<l+e;u++)w[u]=-w[u];if(w[l+1]<=0||w[l+2]<=0)return {};}
  for(int k=0;k<l;k++){for(int u=0;u<e;u++)w[k]+=zz[u][k]*w[l+u];w[k]*=cs[k];}}
 else{I B=0,C=0;for(int k=0;k<l;k++){int r=k%2?-1:1;B+=r*b[0][k];C+=r*b[1][k];}if(B==0||C==0||sg(B)==sg(C))return {};I alpha=abs(C),beta=abs(B);w[l]=alpha;w[l+1]=beta;I bdot=0;for(int k=1;k<l;k++){z[k]=-z[k-1]+(b[0][k-1]-b[0][k])*alpha+(b[1][k-1]-b[1][k])*beta;bdot+=b[0][k]*z[k];}I t=(-h.a(s[l],s[l+1])*beta-bdot)/B;if((-h.a(s[l],s[l+1])*beta-bdot)%B)return {};for(int k=0;k<l;k++)w[k]=cs[k]*(z[k]+(k%2?-t:t));}
 Support p{s,w};return positive(h,p)?p:Support{};
}
// Explicit directed triangle with unanimous fourth vertex.
bool cone(const Host&h,const vector<int>&s){for(int i:s)for(int j:s)if(j>i)for(int k:s)if(k>j&&h.a(i,j)==h.a(j,k)&&h.a(j,k)==h.a(k,i))for(int x:s)if(x!=i&&x!=j&&x!=k&&h.a(x,i)==h.a(x,j)&&h.a(x,j)==h.a(x,k))return true;return false;}
// Find an explicit signed-carousel isomorphism by antitwin edges. Check
// every arc before using it. Failure to find it never rejects a graph.
vector<int> signedOrder(const Host&h,const vector<int>&s){vector<int>r{s[0]};for(int k=1;k<(int)s.size();k++){int u=r.back(),v=-1;for(int j:s){if(h.a(j,u)!=1)continue;bool ok=true;for(int z:s)if(z!=u&&z!=j&&h.a(u,z)!=-h.a(j,z)){ok=false;break;}if(ok){if(v>=0)return {};v=j;}}if(v<0||find(r.begin(),r.end(),v)!=r.end())return {};r.push_back(v);}for(int i=0;i<(int)s.size();i++)for(int j=i+1;j<(int)s.size();j++)if(h.a(r[i],r[j])!=oldarc(i,j))return {};return r;}
Mask row(const Host&h,int x,const vector<int>&r){Mask p=0;for(int i=0;i<(int)r.size();i++)if(h.a(x,r[i])>0)p|=1u<<i;return p;}
vector<vector<int>> msets[15];
void prepare(){for(int n=m;n<=m+3;n++){msets[n].clear();for(Mask b=1;b<(1u<<n);b++)if(pop(b)==m)msets[n].push_back(ids(b,n));}}
// A direct forbidden witness is either positive noncarousel (nonuniform
// weights or actual cone), or an explicit R_m with a previously banned row.
bool forbidden(const Host&h,const set<Mask>&ban){for(auto&s:msets[h.n]){auto p=locate(h,s);if(p.s.empty())continue;req(positive(h,p),"invalid located witness");if(!all_of(p.w.begin(),p.w.end(),[&](I x){return x==p.w[0];})||cone(h,s))return true;auto r=signedOrder(h,s);if(r.empty())continue;for(int x=0;x<h.n;x++)if(find(r.begin(),r.end(),x)==r.end()&&ban.count(canonical(row(h,x,r))))return true;}return false;}
Support equilibrium(const Host&h,Mask p){int z=0;for(int i=0;i<m;i++)z=max(0,z-signat(p,i));Support P;for(int i=0;i<m;i++){int a=signat(p,i),w=max(0,2*z-a);if(w){P.s.push_back(i);P.w.push_back(w);}z=max(0,z-a);}P.s.push_back(m);P.w.push_back(1);req(positive(h,P),"invalid equilibrium witness");req((int)P.s.size()==m+1-margin(p),"wrong support size");return P;}
struct Pair{Support P,Q;};
struct Case{int m,k;Mask p;map<Mask,Pair>anchor;};
Support readSupport(istream&in,int n){Mask b;req(bool(in>>b),"missing support");Support p;p.s=ids(b,n);for(int i:p.s){(void)i;I w;req(bool(in>>w)&&w>0&&w<1000000,"bad weight");p.w.push_back(w);}return p;}
vector<Case> readCases(istream&in){vector<Case>cases;string line;while(getline(in,line)){if(line.empty())continue;istringstream s(line);char type;req(bool(s>>type),"bad line");if(type=='M'){req(bool(s>>m)&&(m==9||m==11),"unsupported m");}else if(type=='B'){string p;int k;req(m&&bool(s>>p>>k)&&k>=0&&k<m,"bad base case");cases.push_back({m,k,parse(p,m),{}});}else if(type=='A'){req(!cases.empty()&&cases.back().m==m,"orphan anchor");string y;req(bool(s>>y),"missing anchor row");Mask r=parse(y,m+1);Pair v{readSupport(s,m+2),readSupport(s,m+2)};req(cases.back().anchor.emplace(r,v).second,"duplicate anchor");}else req(false,"unknown line");string extra;req(!(s>>extra),"extra tokens");}return cases;}
struct Stats{int cases=0,anchors=0;uint64_t rowTests=0,violations=0,forbidden=0,anchorViolations=0;};
void comparison(const Host&base,const Pair&p){int j=p.P.s.size(),k=p.Q.s.size();req(j<m&&k<m&&positive(base,p.P)&&positive(base,p.Q),"invalid comparison supports");int lo=-(m-j-1)-delta(base,p.P),hi=(m-k-1)-delta(base,p.Q);req(lo>hi,"comparison has no strict bound separation");}
bool violates(const Host&h,int x,const Pair&p){int a=sg(payoff(h,x,p.P)),b=sg(payoff(h,x,p.Q));req(a&&b,"zero payoff");return a>b;}
void anchorCheck(const Case&c,Mask y,const Pair&p,const set<Mask>&ban,Stats&st){Host base(m+2);base.setrow(m,c.p);base.setrow(m+1,y);comparison(base,p);st.anchors++;Host h(m+3);h.setrow(m,c.p);h.setrow(m+1,y);for(Mask z=0;z<(1u<<(m+2));z++){h.setrow(m+2,z);st.rowTests++;if(!violates(h,m+2,p))continue;st.anchorViolations++;req(forbidden(h,ban),"unblocked third-row violation");st.forbidden++;}}
void checkCase(const Case&c,set<Mask>&ban,Stats&st){req(c.m==m&&margin(c.p)>=3&&margin(c.p)<m,"not an intermediate margin");req(!ban.count(canonical(c.p)),"repeated pattern");Host base(m+1);base.setrow(m,c.p);Pair p;p.P=equilibrium(base,c.p);for(int i=0;i<m;i++)if(i!=c.k&&i!=(c.k+1)%m){p.Q.s.push_back(i);p.Q.w.push_back(1);}req(delta(base,p.P)==-(m+1-(int)p.P.s.size())&&delta(base,p.Q)==1,"bad base imbalances");comparison(base,p);Host h(m+2);h.setrow(m,c.p);set<Mask>used;for(Mask y=0;y<(1u<<(m+1));y++){h.setrow(m+1,y);st.rowTests++;if(!violates(h,m+1,p))continue;st.violations++;if(forbidden(h,ban)){st.forbidden++;continue;}auto it=c.anchor.find(y);req(it!=c.anchor.end(),"unblocked second-row violation with no anchor");anchorCheck(c,y,it->second,ban,st);used.insert(y);}for(auto&[y,pair]:c.anchor)if(!used.count(y))anchorCheck(c,y,pair,ban,st);ban.insert(canonical(c.p));st.cases++;}
void coverage(const set<Mask>&ban,const Stats&s){for(Mask p=0;p<(1u<<m);p++)if(3<=margin(p)&&margin(p)<m)req(ban.count(canonical(p)),"uncovered intermediate margin");cout<<"PASS m="<<m<<" patterns="<<s.cases<<" anchors="<<s.anchors<<" rows="<<s.rowTests<<" second violations="<<s.violations<<" third violations="<<s.anchorViolations<<" direct forbidden witnesses="<<s.forbidden<<"\n";}
int main(int argc,char**argv){try{req(argc==2,"provide table path");ifstream f(argv[1]);req(bool(f),"cannot read table");auto cases=readCases(f);req(!cases.empty(),"empty table");m=0;set<Mask>ban;Stats st;for(auto&c:cases){if(c.m!=m){if(m)coverage(ban,st);m=c.m;prepare();ban.clear();st=Stats{};}checkCase(c,ban,st);}coverage(ban,st);return 0;}catch(exception&e){cerr<<"FAIL: "<<e.what()<<"\n";return 1;}}
