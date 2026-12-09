// Exact natural affine rank-five coefficientwise TN certificate modulo z^2.
// Depends on Agent44's exact dual-number symmetric-polynomial engine.
#define main tangent_agent44_original_main
#include "ramanujan-affine-tangent-agent44.cpp"
#undef main
using PV=vector<P>;
PV band12(const PV& d,int k){PV g;for(auto&p:d)g.push_back(p.band(3,k));return g;}
void add12(PV&a,const PV&b,long long c=1){assert(a.size()==b.size());for(int j=0;j<(int)a.size();j++)a[j]+=P(c)*b[j];}
bool neg12(const PV&v){return symsigns(v).second!=0;}
P vratio12(const Id&mu,int gap){long long a=1;for(int d:mu){assert(d>=0);if(d>1)return P();if(d==0)a*=gap;}return P(a);}
int main(int argc,char**argv){assert(argc==2);bool cor=string(argv[1])=="corner";assert(cor||string(argv[1])=="norm");const int m=4,K=20,J=cor?0:4,p=K+m,b=labels(m,K,J).size()-1,e=b-1,v=e-1,r=m+!cor;c=P(1);M=4;
 Id baseI=cor?Id{}:Id{0},plusI=baseI,prevI=baseI;plusI.push_back(b+1);prevI.push_back(b);
 const int top=cor?1:2,loss=cor?6:15,deg=cor?23:22;
 long long total=0,badzero=0,badlin=0,totaldonors=0,payments=0;
 for(int k=0;k<=r;k++){SymCheck chk(m,K,cor,k,J);Id I;long long cases=0,zbad=0;set<Id>bad,used;PV initial(1<<chk.r);initial[0]=P(1);
 auto rec=[&](auto&&self,int first,const PV&a)->void{int rem=k-I.size();if(!rem){cases++;auto d=chk.det_wedge(a),g=band12(d,0),h=band12(d,1);
  if(I==baseI||I==plusI){int degree=I==baseI?deg:deg+p-8;assert(neg12(g));zbad++;for(int j=0;j<(int)g.size();j++){P val=P(top)*(I==baseI?P(isum(chk.partitions[j])==0):vratio12(chk.partitions[j],1));assert(g[j].band(0,degree)==val);assert(g[j].band(0,degree-1)==P(-loss)*val);assert(g[j].deg(0)<=degree);g[j]+=P(loss)*val.shift(0,degree-1);}}
  else if(I==prevI){for(int j=0;j<(int)g.size();j++){P val=P(top)*vratio12(chk.partitions[j],2);assert(!signs(g[j].band(0,deg+p-9)-val).second);}}
  assert(!neg12(g));if(neg12(h))bad.insert(I);return;}
 for(int i=first;i<=(int)chk.L.size()-rem;i++){I.push_back(i);auto w=chk.wedge(a,i);self(self,i+1,w);I.pop_back();}};rec(rec,0,initial);
 map<Id,PV> groups;
 for(auto&I:bad){assert(has(I,b)&&has(I,b+1)&&!has(I,e));auto g=band12(chk.det(I),1);
  auto donor=[&](Id D,int factor){assert(!bad.count(D)&&used.insert(D).second);auto d=chk.det(D);for(auto&p:d)assert(p.band(3,0).empty());assert(!neg12(d));add12(g,band12(d,1),factor);};
  donor(replaceid(I,b,e),1);donor(replaceid(I,b+1,e),p+2);
  for(int j=v;j>=0&&has(I,j);j-=2){assert(!has(I,j-1));donor(replaceid(I,j,j-1),1);}groups[I]=move(g);
 }
 map<Id,vector<pair<Id,int>>> debt;
 for(auto&[I,g]:groups){if(!neg12(g))continue;assert(has(I,v));Id W=I;int factor=1,j=v;while(has(I,j-2))j-=2;
  for(int h:I)if(h<j)assert(h<=j-3);
  for(int h=j;h<=v;h+=2){factor*=p-(v-h)-2;W=replaceid(W,h,h-2);}assert(groups.count(W)&&!neg12(groups.at(W)));debt[W].push_back({I,factor});
 }
 int paid=0,maxspend=0;for(auto&[W,ds]:debt){int s=ds.size();maxspend=max(maxspend,s);
  for(auto&[I,factor]:ds){auto check=groups.at(I);for(auto&p:check)for(auto&[ex,a]:p.t)a*=s;add12(check,groups.at(W),factor);assert(!neg12(check));paid++;}
 }
 cout<<"PASS "<<(cor?"corner":"norm")<<" k="<<k<<" subsets="<<cases<<" signed zero patterns="<<zbad<<" signed linear patterns="<<bad.size()<<" distinct donors="<<used.size()<<" residual payments="<<paid<<" max spend="<<maxspend<<'\n'<<flush;
 const long long expectCasesC[]={1,26,325,2600,14950},expectZeroC[]={1,1,0,0,0},expectCasesN[]={1,30,435,4060,27405,142506},expectZeroN[]={0,1,1,0,0,0},expectLin[]={0,0,1,20,190,1140},expectDonors[]={0,0,2,41,400,2470},expectPayments[]={0,0,0,1,19,171},expectSpends[]={0,0,0,1,2,3};
 assert(cases==(cor?expectCasesC[k]:expectCasesN[k])&&zbad==(cor?expectZeroC[k]:expectZeroN[k])&&bad.size()==expectLin[k]&&used.size()==expectDonors[k]&&paid==expectPayments[k]&&maxspend==expectSpends[k]);
 total+=cases;badzero+=zbad;badlin+=bad.size();totaldonors+=used.size();payments+=paid;
 }
 cout<<"ALL PASS "<<(cor?"corner":"norm")<<" "<<total<<" low subsets, "<<badzero<<" signed zero patterns, "<<badlin<<" signed linear patterns, "<<totaldonors<<" distinct donors, "<<payments<<" residual payments\n";
}
