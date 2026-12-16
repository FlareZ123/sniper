// Exact Schur-to-monomial symmetric compression of high-node quotients.
#include "ramanujan-affine-tangent-agent44.hpp"
#include <numeric>
int isum(const Id&v){return accumulate(v.begin(),v.end(),0);}
using KKey=pair<Id,Id>;
map<KKey,Z> kc;
Z kostka(const Id&lambda,const Id&mu){
 if(lambda.size()!=mu.size()||isum(lambda)!=isum(mu))throw 20;
 if(lambda.empty())return Z(1);
 if(lambda.size()==1)return Z(lambda[0]==mu[0]);
 KKey key{lambda,mu};auto it=kc.find(key);if(it!=kc.end())return it->second;
 int s=0;for(size_t i=0;i<lambda.size();i++){s+=lambda[i]-mu[i];if(s<0)return kc[key]=0;}
 Id nu(lambda.size()-1),sub(mu.begin(),mu.end()-1);int target=isum(sub);Z v=0;
 auto rec=[&](auto&&self,int i,int sum)->void{
  if(i==(int)nu.size()){if(sum==target)v+=kostka(nu,sub);return;}
  int lo=lambda[i+1],hi=lambda[i];int mn=0,mx=0;for(int j=i+1;j<(int)nu.size();j++){mn+=lambda[j+1];mx+=lambda[j];}
  lo=max(lo,target-sum-mx);hi=min(hi,target-sum-mn);
  for(int n=lo;n<=hi;n++){nu[i]=n;self(self,i+1,sum+n);}
 };
 rec(rec,0,0);return kc[key]=v;
}
struct SymCheck{
 int m,K,J,k,r,h;bool cor;vector<vector<P>> L,H;vector<Id> powers,partitions;vector<vector<pair<int,Z>>> to_mono;
 map<pair<int,Id>,P> hidets,lodets;
 vector<vector<pair<int,P>>> parts;
 SymCheck(int m_,int K_,bool cor_,int k_,int J_):m(m_),K(K_),J(J_),k(k_),r(m_+!cor_),h(r-k_),cor(cor_),L(basis(m,K,cor,J)){
  if(cor&&J)throw 21;
  // H[d] = coefficient of u^d in high polynomial C(m+K+1+u).
  auto hp=high(m,cor);H.assign(m+2,vector<P>(r));int b=m+K+2;
  vector<vector<Z>> bin(m+2);for(int i=0;i<=m+1;i++){bin[i].resize(i+1);bin[i][0]=bin[i][i]=1;for(int j=1;j<i;j++)bin[i][j]=bin[i-1][j-1]+bin[i-1][j];}
  vector<Z> bp(m+2,1);for(int i=1;i<=m+1;i++)bp[i]=bp[i-1]*b;
  for(int i=0;i<r;i++)for(auto&[e,a]:hp[i].t){int d=(e>>32)&65535;E ee=e&~(E(65535)<<32);if(d>m+1)throw 22;for(int j=0;j<=d;j++)H[j][i].add(ee,a*bin[d][j]*bp[d-j]);}
  Id v;combos(m+1,h,0,v,powers);for(auto&D:powers){Id lam;for(int i=h-1;i>=0;i--)lam.push_back(D[i]-i);partitions.push_back(lam);}
  to_mono.resize(powers.size());
  for(int i=0;i<(int)powers.size();i++)for(int j=0;j<(int)powers.size();j++)if(isum(partitions[i])==isum(partitions[j])){Z a=kostka(partitions[i],partitions[j]);if(a!=0)to_mono[i].emplace_back(j,a);}
  parts.resize(powers.size());
  for(int mask=0;mask<(1<<r);mask++)if(popcount((unsigned)mask)==k){int sum=isum(bits(mask));for(int i=0;i<(int)powers.size();i++){P p=hidet(((1<<r)-1)^mask,powers[i]);if((sum-k*(k-1)/2)&1)p=-p;if(!p.empty())parts[i].emplace_back(mask,move(p));}}
 }
 P detsub(int mask,Id cols,const vector<vector<P>>&M,map<pair<int,Id>,P>&cache){if(!mask)return P(1);auto key=make_pair(mask,cols);auto it=cache.find(key);if(it!=cache.end())return it->second;int j=cols.front();cols.erase(cols.begin());P d;int n=0;for(int i:bits(mask)){if(!M[j][i].empty()){auto p=M[j][i]*detsub(mask^(1<<i),cols,M,cache);if(n&1)d-=p;else d+=p;}n++;}return cache[key]=move(d);}
 P hidet(int mask,const Id&cols){return detsub(mask,cols,H,hidets);}
 P lodet(int mask,const Id&cols){return detsub(mask,cols,L,lodets);}
 vector<P> det_wedge(const vector<P>&w){vector<P> out(powers.size());for(int i=0;i<(int)powers.size();i++){P d;for(auto&[mask,p]:parts[i])d+=w[mask]*p;if(d.empty())continue;for(auto&[j,a]:to_mono[i]){if(a==1)out[j]+=d;else for(auto&[e,v]:d.t)out[j].add(e,a*v);}}return out;}
 vector<P> wedge(const vector<P>&w,int col){vector<P> v(1<<r);for(int mask=0;mask<(1<<r);mask++){if(w[mask].empty())continue;for(int i=0;i<r;i++){if((mask>>i)&1||L[col][i].empty())continue;P p=w[mask]*L[col][i];if(popcount((unsigned)mask>>(i+1))&1)v[mask|(1<<i)]-=p;else v[mask|(1<<i)]+=p;}}return v;}
 vector<P> det(const Id&ids){vector<P> w(1<<r);w[0]=P(1);for(int i:ids)w=wedge(w,i);return det_wedge(w);}
};
pair<long long,long long> symsigns(const vector<P>&v){long long pos=0,neg=0;for(auto&p:v){auto[a,b]=signs(p);pos+=a;neg+=b;}return {pos,neg};}
vector<int> symdeficits(const vector<P>&v){int d=-1;for(auto&p:v)d=max(d,p.deg(0));set<int> out;for(auto&p:v)for(int e=0;e<=p.deg(0);e++)if(signs(p.band(0,e)).second)out.insert(d-e);return vector<int>(out.begin(),out.end());}

// All low subsets, with high variables unbounded in the monomial-symmetric basis.
// For the rank<=3 theorem every constant band is good; zero determinants are allowed.
set<Id> base(int m,bool cor,int K,int J,int k){SymCheck chk(m,K,cor,k,J);Id I;long long np=0,nn=0,ncase=0;set<Id> bad;vector<P>w(1<<chk.r);w[0]=P(1);
 auto rec=[&](auto&&self,int first,const vector<P>&a)->void{int rem=k-I.size();if(!rem){auto d=chk.det_wedge(a);auto[pos,neg]=symsigns(d);np+=pos;nn+=neg;ncase++;for(auto&p:d)if(signs(p.band(3,0)).second)throw runtime_error("negative constant band");if(neg)bad.insert(I);return;}for(int i=first;i<=(int)chk.L.size()-rem;i++){I.push_back(i);auto b=chk.wedge(a,i);self(self,i+1,b);I.pop_back();}};rec(rec,0,w);
 cout<<"BASE "<<cor<<" m="<<m<<" K="<<K<<" J="<<J<<" k="<<k<<" cases="<<ncase<<" positive="<<np<<" negative="<<nn<<" bad="<<bad.size()<<'\n'<<flush;return bad;}
bool has(const Id&I,int x){return find(I.begin(),I.end(),x)!=I.end();}
Id replaceid(Id I,int a,int b){auto it=find(I.begin(),I.end(),a);if(it==I.end()||has(I,b))throw runtime_error("invalid donor");*it=b;sort(I.begin(),I.end());return I;}
vector<P> group(SymCheck&chk,const Id&I,int b,int e,int p,const set<Id>&bad){auto D=replaceid(I,b,e),E=replaceid(I,b+1,e);if(bad.count(D)||bad.count(E))throw runtime_error("signed donor");auto a=chk.det(I),d=chk.det(D),f=chk.det(E);for(int i=0;i<(int)a.size();i++){if(!d[i].band(3,0).empty()||!f[i].band(3,0).empty())throw runtime_error("donor constant");a[i]=a[i].band(3,1)+d[i].band(3,1)+P(p+2)*f[i].band(3,1);}return a;}
void pay(int m,bool cor,int K,int J,const set<Id>&bad){int n=labels(m,K,J).size(),b=n-1,e=n-2,p=K+m;set<Id>donors;long long np=0;
 for(auto&I:bad){if(!has(I,b)||!has(I,b+1)||has(I,e))throw runtime_error("unexpected signed tuple");for(Id D:{replaceid(I,b,e),replaceid(I,b+1,e)})if(!donors.insert(D).second)throw runtime_error("donor reuse");
 SymCheck chk(m,K,cor,I.size(),J);auto a=group(chk,I,b,e,p,bad);
 if(has(I,e-1)){if(m!=2||cor||I!=Id{e-1,b,b+1})throw runtime_error("unexpected consecutive boundary run");Id D4=replaceid(I,e-1,e-2),W=replaceid(I,e-1,e-3);if(bad.count(D4)||!donors.insert(D4).second||!bad.count(W))throw runtime_error("invalid extra donor");auto d4=chk.det(D4),w=group(chk,W,b,e,p,bad);if(symsigns(w).second)throw runtime_error("signed earlier group");int residual=0;for(int i=0;i<(int)a.size();i++){if(!d4[i].band(3,0).empty())throw runtime_error("earlier extra constant");a[i]+=d4[i].band(3,1);for(auto&[ee,k]:a[i].t)if(k<0){if((ee&65535)!=18)throw runtime_error("unexpected residual degree");Z z=w[i].t.count(ee)?w[i].t.at(ee):Z(0);if(z<=0)throw runtime_error("missing residual donor");k+=Z(p-2)*z;residual++;}}if(residual!=1)throw runtime_error("residual count");}
 auto [pos,neg]=symsigns(a);if(neg)throw runtime_error("signed boundary group");np+=pos;cout<<"PAY ";printids(I);cout<<pos<<','<<neg<<'\n'<<flush;
 }cout<<"PASS ALL "<<bad.size()<<" groups, "<<np<<" positive grouped coefficients\n";
}
int main(int argc,char**argv){if(argc!=3){cerr<<"usage: cert rank(2 or 3) corner|norm\n";return 1;}int rank=stoi(argv[1]);bool cor=string(argv[2])=="corner";if(rank<2||rank>3||(!cor&&string(argv[2])!="norm"))return 1;int m=rank-1,K=20,J=cor?0:m;c=P(1);M=4;set<Id>bad;for(int k=0;k<=m+!cor;k++){auto b=base(m,cor,K,J,k);bad.insert(b.begin(),b.end());}int expected=rank==2?(cor?0:1):(cor?1:21);if(bad.size()!=expected)throw runtime_error("exception count");pay(m,cor,K,J,bad);}
