#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <set>
#include <utility>
#include <vector>
using namespace std;
using Mask=uint32_t;
int pc(Mask x){return __builtin_popcount(x);} int lsb(Mask x){return __builtin_ctz(x);} Mask bit(int i){return Mask(1)<<i;}
struct Search{
 int n,d1,d2,a,u; vector<Mask> R;vector<pair<int,int>> re;vector<int> lo,hi;vector<Mask> A;
 int lowtype=1,hightype=1000000; uint64_t redtypes=0,incidence=0,residualbad=0,ambient=0,connected=0,rho3=0;
 Search(int N):n(N),d1(3),d2(3),a(9),u(n-3-a),R(u),lo(u),hi(u),A(n){}
 bool has_ind(vector<Mask> const&B,Mask P,int k){if(k==0)return true;if(pc(P)<k)return false;while(P){int i=lsb(P);P^=bit(i);if(has_ind(B,P&~B[i],k-1))return true;if(pc(P)<k)break;}return false;}
 bool four_free(vector<Mask> const&B){return !has_ind(B,bit(B.size())-1,4);}
 void add(int i,int j){assert(i!=j&&!(A[i]&bit(j)));A[i]|=bit(j);A[j]|=bit(i);}void del(int i,int j){A[i]^=bit(j);A[j]^=bit(i);}
 void ambient_check(){ambient++;Mask seen=1,old=0;while(seen!=old){old=seen;for(Mask s=seen;s;s&=s-1)seen|=A[lsb(s)];}if(pc(seen)!=n)return;connected++;
  vector<Mask>N(n),B(n);vector<Mask> E;for(int i=0;i<n;i++){assert(pc(A[i])==3);N[i]=A[i]|bit(i);for(Mask s=A[i]&~(bit(i+1)-1);s;s&=s-1)E.push_back(bit(i)|bit(lsb(s)));}for(int i=0;i<n;i++){B[i]=N[i];for(Mask s=A[i];s;s&=s-1)B[i]|=N[lsb(s)];}assert(!(B[0]&(bit(1)|bit(2)))&&!(B[1]&bit(2)));if(!four_free(B))return;rho3++;
  for(Mask m=0;m<bit(n);m++)if(pc(m)==6){Mask hit=0;for(Mask s=m;s;s&=s-1)hit|=N[lsb(s)];bool ok=true;for(Mask e:E)if(!(hit&e)){ok=false;break;}if(ok)return;}
  cerr<<"COUNTEREXAMPLE n="<<n<<" d1="<<d1<<"\n";for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)if(A[i]&bit(j))cerr<<i<<","<<j<<" ";cerr<<endl;exit(1);
 }
 void extra(int i){if(i==a){ambient_check();return;}int need=3-pc(A[3+i]);Mask avail=0;for(int j=i+1;j<a;j++)if(pc(A[3+j])<3)avail|=bit(j);if(need==0){extra(i+1);return;}for(Mask m=avail;m;m=(m-1)&avail)if(pc(m)==need){for(Mask t=m;t;t&=t-1)add(3+i,3+lsb(t));extra(i+1);for(Mask t=m;t;t&=t-1)del(3+i,3+lsb(t));}}
 void groups(vector<Mask> const& bins){Mask all=bit(a)-1;vector<Mask>B(u),ubins(u);for(int i=0;i<u;i++){B[i]=R[i]|bit(i);for(Mask s=R[i];s;s&=s-1)B[i]|=R[lsb(s)];}for(int i=0;i<a;i++)for(Mask s=bins[i];s;s&=s-1){B[lsb(s)]|=bins[i];ubins[lsb(s)]|=bit(i);}vector<Mask>pairb,trib;for(int i=0;i<u;i++)for(int j=i+1;j<u;j++)if(!(B[i]&bit(j))){Mask b=ubins[i]|ubins[j];pairb.push_back(b);for(int k=j+1;k<u;k++)if(!((B[i]|B[j])&bit(k)))trib.push_back(b|ubins[k]);}sort(pairb.begin(),pairb.end());pairb.erase(unique(pairb.begin(),pairb.end()),pairb.end());sort(trib.begin(),trib.end());trib.erase(unique(trib.begin(),trib.end()),trib.end());
 for(Mask g=1;g<bit(a);g++)if(pc(g)==3&&(g&1)){Mask rest=all^g;bool reject=false;for(Mask b:trib)if(!(b&g)){reject=true;break;}if(reject)continue;for(Mask b:pairb)if(!(b&rest)){reject=true;break;}if(reject)continue;
 for(Mask h=rest;h;h=(h-1)&rest)if(pc(h)==3&&(h&(rest&-rest))){Mask z=rest^h;bool ok=true;for(Mask b:trib)if(!(b&h)||!(b&z)){ok=false;break;}if(!ok)continue;for(Mask b:pairb)if(!(b&~h)||!(b&~z)){ok=false;break;}if(!ok)continue;
 fill(A.begin(),A.end(),0);for(auto [i,j]:re)add(3+a+i,3+a+j);for(int i=0;i<a;i++){add((g&bit(i))?0:((h&bit(i))?1:2),3+i);for(Mask s=bins[i];s;s&=s-1)add(3+i,3+a+lsb(s));}extra(0);}}}
 void filter(vector<Mask> const& bins){incidence++;vector<Mask>B(u);for(int i=0;i<u;i++){B[i]=R[i]|bit(i);for(Mask s=R[i];s;s&=s-1)B[i]|=R[lsb(s)];}for(Mask b:bins)for(Mask s=b;s;s&=s-1)B[lsb(s)]|=b;if(!four_free(B))return;
  vector<Mask>C(u+a);for(int e=0;e<(int)re.size();e++){auto [v,w]=re[e];Mask endpoints=bit(v)|bit(w);for(int i=0;i<u;i++)if((R[i]|bit(i))&endpoints)C[i]|=bit(e);for(int i=0;i<a;i++)if(bins[i]&endpoints)C[u+i]|=bit(e);}Mask all=bit(re.size())-1;for(int i=0;i<u+a;i++)for(int j=i;j<u+a;j++)for(int k=j;k<u+a;k++)if((C[i]|C[j]|C[k])==all)return;residualbad++;groups(bins);
 }
 void incidences(int i,vector<Mask> const& bins){if(i==u){filter(bins);return;}int slots=0;Mask avail=0;for(int j=0;j<a;j++){slots+=2-pc(bins[j]);if(pc(bins[j])<2)avail|=bit(j);}int required=0;for(int j=i;j<u;j++)required+=lo[j];if(slots<required)return;
  set<vector<Mask>> next;for(Mask s=avail;s;s=(s-1)&avail){int k=pc(s);if(k<lo[i]||k>hi[i])continue;auto b=bins;for(Mask t=s;t;t&=t-1)b[lsb(t)]|=bit(i);sort(b.begin(),b.end());next.insert(b);}for(auto const&b:next){if(i>=3){vector<Mask>B(u);for(int j=0;j<u;j++){B[j]=R[j]|bit(j);for(Mask s=R[j];s;s&=s-1)B[j]|=R[lsb(s)];}for(Mask t:b)for(Mask s=t;s;s&=s-1)B[lsb(s)]|=t;if(has_ind(B,bit(i+1)-1,4))continue;}incidences(i+1,b);}
 }
 void types(int left,int start,vector<pair<int,bool>>&parts){if(left==0){int cost=0,off=0;fill(R.begin(),R.end(),0);re.clear();auto red=[&](int i,int j){R[i]|=bit(j);R[j]|=bit(i);re.emplace_back(i,j);};for(auto [m,c]:parts){cost+=(m-(c?0:1)+3)/4;for(int j=0;j<m-1;j++)red(off+j,off+j+1);if(c)red(off,off+m-1);off+=m;}if(cost<=3)return;redtypes++;if(redtypes<(uint64_t)lowtype||redtypes>(uint64_t)hightype)return;for(int i=0;i<u;i++){lo[i]=hi[i]=3-pc(R[i]);}incidences(0,vector<Mask>(a));cerr<<"type "<<redtypes<<" finished; ";for(auto [m,c]:parts)cerr<<(c?"C":"P")<<m<<" ";cerr<<"inc="<<incidence<<" bad="<<residualbad<<" ambient="<<ambient<<" rho3="<<rho3<<endl;return;}
  for(int m=start;m<=left;m++)for(int c=0;c<=1;c++){if(c&&m<3)continue;if(!parts.empty()&&parts.back().first==m&&parts.back().second>c)continue;parts.emplace_back(m,c);types(left-m,m,parts);parts.pop_back();}}
 void run(){vector<pair<int,bool>>p;types(u,1,p);cout<<"n="<<n<<" d1="<<d1<<" d2="<<d2<<" U="<<u<<" redtypes="<<redtypes<<" incidence="<<incidence<<" residualbad="<<residualbad<<" ambient="<<ambient<<" connected="<<connected<<" rho3="<<rho3<<endl;}
};
int main(int argc,char**argv){for(int n:{22,24})if(argc==1||atoi(argv[1])==n){Search s(n);if(argc>2)s.lowtype=atoi(argv[2]);if(argc>3)s.hightype=atoi(argv[3]);s.run();}cout<<"PASS"<<endl;}
