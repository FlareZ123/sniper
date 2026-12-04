// Exact rank-four first-z corner certificate. Extends Agent44's SymCheck.
#define main tangent_agent44_original_main
#include "ramanujan-affine-tangent-agent44.cpp"
#undef main
using PV=vector<P>;
PV band12(const PV& d,int k){PV g;for(auto&p:d)g.push_back(p.band(3,k));return g;}
void add12(PV&a,const PV&b,long long c=1){assert(a.size()==b.size());for(int j=0;j<(int)a.size();j++)a[j]+=P(c)*b[j];}
bool neg12(const PV&v){return symsigns(v).second!=0;}
// Coefficients of product_j (q_j - first) for 2 high variables,
// q_j=p+2+u_j. Monomial-symmetric orbits are indexed by partitions.
P vratio12(const Id&mu,int gap){assert(mu.size()==2);if(mu[0]>1)return P();if(mu[0]==0)return P(gap*gap);if(mu[1]==0)return P(gap);return P(1);}
int main(){const int m=3,K=20,J=0,p=K+m,b=labels(m,K,J).size()-1,e=b-1,v=e-1,w=e-3; c=P(1);M=4;long long total=0,badzero=0,badlin=0,totaldonors=0,payments=0;
 for(int k=0;k<=m;k++){SymCheck chk(m,K,true,k,J);Id I;long long cases=0,zbad=0;set<Id>bad,used;PV initial(1<<chk.r);initial[0]=P(1);
 auto rec=[&](auto&&self,int first,const PV&a)->void{int rem=k-I.size();if(!rem){cases++;auto d=chk.det_wedge(a),g=band12(d,0),h=band12(d,1);
  if(k==0||I==Id{b+1}){int degree=k==0?14:p+8;bool wasbad=neg12(g);assert(wasbad);zbad++;for(int j=0;j<(int)g.size();j++){P val=k==0?P(isum(chk.partitions[j])==0):vratio12(chk.partitions[j],1);assert(g[j].band(0,degree)==val);assert(g[j].band(0,degree-1)==P(-4)*val);assert(g[j].deg(0)<=degree);g[j]+=P(4)*val.shift(0,degree-1);}assert(!neg12(g));}
  else if(I==Id{b}){for(int j=0;j<(int)g.size();j++){P val=vratio12(chk.partitions[j],2);assert(!signs(g[j].band(0,p+7)-val).second);}}
  assert(!neg12(g));if(neg12(h))bad.insert(I);return;}
 for(int i=first;i<=(int)chk.L.size()-rem;i++){I.push_back(i);auto b=chk.wedge(a,i);self(self,i+1,b);I.pop_back();}};rec(rec,0,initial);
 map<Id,PV> groups;
 for(auto&I:bad){assert(has(I,b)&&has(I,b+1)&&!has(I,e));auto g=band12(chk.det(I),1);
  auto donor=[&](Id D,int factor){assert(!bad.count(D)&&used.insert(D).second);auto d=chk.det(D);for(auto&p:d)assert(p.band(3,0).empty());assert(!neg12(d));add12(g,band12(d,1),factor);};
  donor(replaceid(I,b,e),1);donor(replaceid(I,b+1,e),p+2);
  if(has(I,v)){assert(k==3&&I==Id({v,b,b+1}));donor(replaceid(I,v,e-2),1);}
  groups[I]=move(g);
 }
 set<Id> spends;long long paid=0;
 for(auto&[I,g]:groups){if(!neg12(g))continue;assert(k==3&&I==Id({v,b,b+1}));Id W=replaceid(I,v,w);assert(groups.count(W)&&!neg12(groups.at(W))&&spends.insert(W).second);auto check=g;add12(check,groups.at(W),p-2);assert(!neg12(check));paid++;}
 cout<<"PASS k="<<k<<" subsets="<<cases<<" signed zero patterns="<<zbad<<" signed linear patterns="<<bad.size()<<" distinct donors="<<used.size()<<" residual payments="<<paid<<'\n'<<flush;
 const long long expectCases[]={1,25,300,2300},expectZero[]={1,1,0,0},expectLin[]={0,0,1,20},expectDonors[]={0,0,2,41},expectPayments[]={0,0,0,1};assert(cases==expectCases[k]&&zbad==expectZero[k]&&bad.size()==expectLin[k]&&used.size()==expectDonors[k]&&paid==expectPayments[k]);
 total+=cases;badzero+=zbad;badlin+=bad.size();totaldonors+=used.size();payments+=paid;
 }
 cout<<"ALL PASS "<<total<<" low subsets, "<<badzero<<" signed zero patterns, "<<badlin<<" signed linear patterns, "<<totaldonors<<" distinct donors, "<<payments<<" residual payments\n";
}
