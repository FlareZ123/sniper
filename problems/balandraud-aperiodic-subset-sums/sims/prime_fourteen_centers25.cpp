// Exact affine fiber classification for cyclic quotient 14.
#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <numeric>
#include <set>
#include <vector>
using namespace std;
constexpr int Q=14,P=29;
int mod(int a,int p){return (a%p+p)%p;}
vector<int> primes(int x){vector<int> p;x=abs(x);assert(x>0);for(int d=2;d*d<=x;d++)if(x%d==0){if(d>=P)p.push_back(d);while(x%d==0)x/=d;}if(x>=P)p.push_back(x);return p;}
struct Stats {long long cases=0,assign=0,valid=0,period=0,nonperiod=0,free=0,modular=0,bad=0;int norm=0,lim=0,mincount=999,mingain=999,maxprime=0;};
Stats two[Q],three[Q];
struct Case {
 int o,n,r,all,ba;vector<int>L,rr;vector<vector<int>> B,M,A;vector<vector<int16_t>> sums;vector<int> residue;vector<unsigned> Z;vector<int> div;vector<char> good;vector<int> work;
 Case(istream&in,int oo,int yy):o(oo),n(oo+1),r(yy),all((1<<oo)-1),ba((1<<n)-1),L(o),B(n,vector<int>(n)),M(n,vector<int>(n)),residue(all+1),Z(all+1),div(all+1),good(all+1),work(all+1){
  for(int &j:L)in>>j;assert(is_sorted(L.begin(),L.end())&&L.front()>0&&L.back()<Q);
  for(auto&v:B)for(int &x:v)in>>x;for(auto&v:M)for(int &x:v)in>>x;
  for(int i=0;i<n;i++){int t=0;assert(B[i][0]==1);for(int j=1;j<n;j++){assert(B[i][j]==0||B[i][j]==1);t+=L[j-1]*B[i][j];}assert(t%Q==r);for(int j=0;j<n;j++){int s=0;for(int k=0;k<n;k++)s+=B[i][k]*M[k][j];assert(s==Q*(i==j));}}
  Z[0]=1;div[0]=Q;for(int m=1;m<=all;m++){int j=__builtin_ctz((unsigned)m),s=m^(1<<j);residue[m]=(residue[s]+L[j])%Q;unsigned z=Z[s];Z[m]=z|((z<<L[j])|(z>>(Q-L[j])))&((1<<Q)-1);div[m]=gcd(div[s],L[j]);good[m]=(__builtin_popcount(Z[m])==Q/div[m]&&div[m]<Q);for(int t=m;!good[m]&&t;t&=t-1)good[m]=good[m^(t&-t)];}
  for(int m=0;m<=all;m++)if(residue[m]==r){rr.push_back(m);vector<int> a(n);int pos=0,neg=0;for(int j=0;j<n;j++){int t=M[0][j];for(int k=1;k<n;k++)if(m>>(k-1)&1)t+=M[k][j];assert(t%Q==0);a[j]=t/Q;pos+=max(a[j],0);neg-=min(a[j],0);}assert(pos<P-1&&neg<P-1);two[o].lim=max({two[o].lim,pos,neg});A.push_back(a);}
  assert(!rr.empty());for(auto&a:A){vector<int16_t>s(ba+1);for(int b=1;b<=ba;b++){int j=__builtin_ctz((unsigned)b);s[b]=s[b^(1<<j)]+a[j];}sums.push_back(move(s));}
 }
 vector<int> coeff(int mask){vector<int> c(o);for(int j=0;j<o;j++)for(int k=0;k<n;k++)if(mask>>k&1)c[j]+=M[j+1][k];return c;}
 void check(vector<int> c,int p,bool rational,Stats&st,bool triple){
  if(!rational)for(int&v:c)v=mod(v,p);
  int z=0;for(int j=0;j<o;j++)if(!c[j])z|=1<<j;
  if(good[z]){st.period++;return;}st.nonperiod++;
  if(rational){int norm=0,i=0;while(gcd(L[i],Q)!=1)i++;for(int j=0;j<o;j++){norm+=abs(c[j]);assert(mod(c[j]*L[i]-c[i]*L[j],Q)==0);}st.norm=max(st.norm,norm);assert(norm<Q*P);}
  else st.maxprime=max(st.maxprime,p);
  vector<set<int>> S(Q);for(int m=0;m<=all;m++){if(m){int j=__builtin_ctz((unsigned)m);work[m]=work[m^(1<<j)]+c[j];}S[residue[m]].insert(rational?work[m]:mod(work[m],p));}
  int mn=999,g2=0,g3=0;for(auto&v:S){int k=v.size();mn=min(mn,k);g2+=min(2,k-1);g3+=min(3,k-1);}int target=(o==10?17:o==11?23:o==12?29:36);int gain=o<=11?g2:g3;
  st.mincount=min(st.mincount,mn);st.mingain=min(st.mingain,gain);
  if(mn>=(o<=11?2:3)&&gain>=target)return;
  st.bad++;if(st.bad<=10){cerr<<"BAD o="<<o<<" r="<<r<<" p="<<p<<" rational="<<rational<<" min="<<mn<<" gain2="<<g2<<" gain3="<<g3<<" L=";for(int j:L)cerr<<j<<",";cerr<<" c=";for(int v:c)cerr<<v<<",";cerr<<"\n";}
 }
 void runTwo(){auto&st=two[o];st.cases++;for(int b=0;b<=ba;b++){st.assign++;bool ok=true;for(auto&s:sums){int v=s[b];if(v!=0&&v!=1){ok=false;break;}}if(!ok)continue;st.valid++;check(coeff(b),0,true,st,false);}}
 void runAssign(int b1,int b2){auto&st=three[o];st.assign++;int a=0,b=0;bool found=false;for(auto&s:sums){a=s[b1];b=s[b2];if((a==0&&b==0)||(a==1&&b==0)||(a==0&&b==1))continue;found=true;break;}
  if(!found){st.free++;auto c1=coeff(b1),c2=coeff(b2);int z=0;for(int j=0;j<o;j++)if(!c1[j]&&!c2[j])z|=1<<j;if(!good[z]){st.bad++;cerr<<"BAD free o="<<o<<" r="<<r<<"\n";}return;}
  set<pair<int,int>> R;for(auto [u,v]:vector<pair<int,int>>{{0,0},{1,0},{0,1}}){int N=u-a,D=b-v;if(!D){assert(abs(N)<P);continue;}assert(abs(D)<P);if(D<0){D=-D;N=-N;}int g=gcd(abs(N),D);N/=g;D/=g;if(N&&N!=D)R.emplace(N,D);}
  for(auto [N,D]:R){int bad=0;bool ok=true;for(auto&s:sums){int w=s[b1]*D+s[b2]*N;if(w!=0&&w!=D&&w!=N){bad=w;ok=false;break;}}
   if(ok){st.valid++;auto c1=coeff(b1),c2=coeff(b2);for(int j=0;j<o;j++)c1[j]=D*c1[j]+N*c2[j];check(c1,0,true,st,true);continue;}
   set<int> ps;for(int x:{bad,bad-D,bad-N})for(int p:primes(x))ps.insert(p);
   for(int p:ps){if(!mod(N,p)||!mod(N-D,p)||!mod(D,p))continue;bool pass=true;for(auto&s:sums){int w=mod(s[b1]*D+s[b2]*N,p);if(w!=0&&w!=mod(D,p)&&w!=mod(N,p)){pass=false;break;}}if(pass){st.modular++;auto c1=coeff(b1),c2=coeff(b2);for(int j=0;j<o;j++)c1[j]=D*c1[j]+N*c2[j];check(c1,p,false,st,true);}}
  }
 }
 void rec(int j,int last,int b1,int b2){if(j==n){runAssign(b1,b2);return;}for(int k=0;k<=min(2,last+1);k++)rec(j+1,max(last,k),b1|(k==1?1<<j:0),b2|(k==2?1<<j:0));}
 void runThree(){three[o].cases++;rec(1,0,0,0);}
};
void print(int o,Stats&s,const char*kind){cout<<kind<<" o="<<o<<" cases="<<s.cases<<" assignments="<<s.assign<<" valid="<<s.valid<<" period="<<s.period<<" nonperiod="<<s.nonperiod<<" free="<<s.free<<" modular="<<s.modular<<" bad="<<s.bad<<" norm="<<s.norm<<" lim="<<s.lim<<" mincount="<<s.mincount<<" mingain="<<s.mingain<<" maxprime="<<s.maxprime<<"\n";}
int main(int argc,char**argv){assert(argc==2);ifstream in(argv[1]);int o,r;while(in>>o>>r){Case c(in,o,r);c.runTwo();if(o>=12)c.runThree();}const int expected[]={238,63,12,2};for(int o=10;o<=13;o++){assert(two[o].cases==expected[o-10]&&!two[o].bad);print(o,two[o],"two");if(o>=12){assert(three[o].cases==expected[o-10]&&!three[o].bad&&!three[o].modular);print(o,three[o],"three");}}}
