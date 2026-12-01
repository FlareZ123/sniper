// Exact residual enumeration for rho=2, n=15 or 16.
// Build: g++ -O3 -std=c++17 -Wall -Wextra rho-two-agent37.cpp -o rho-two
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
 uint64_t redtypes=0,incidence=0,residualbad=0,ambient=0,connected=0,rho2=0;
 Search(int N,int D):n(N),d1(D),d2(3),a(d1+d2),u(n-2-a),R(u),lo(u),hi(u),A(n){}
 bool triple_free(vector<Mask> const& B){int m=B.size();Mask all=bit(m)-1;for(int i=0;i<m;i++)for(Mask s=(all&~B[i])&~(bit(i+1)-1);s;s&=s-1){int j=lsb(s);if(all&~(B[i]|B[j])&~(bit(j+1)-1))return false;}return true;}
 void add(int i,int j){assert(i!=j&&!(A[i]&bit(j)));A[i]|=bit(j);A[j]|=bit(i);}void del(int i,int j){A[i]^=bit(j);A[j]^=bit(i);}
 void ambient_check(){ambient++;Mask seen=1,old=0;while(seen!=old){old=seen;for(Mask s=seen;s;s&=s-1)seen|=A[lsb(s)];}if(pc(seen)!=n)return;connected++;
  vector<Mask>N(n),B(n);vector<Mask> E;for(int i=0;i<n;i++){assert(pc(A[i])>=2&&pc(A[i])<=3);N[i]=A[i]|bit(i);for(Mask s=A[i]&~(bit(i+1)-1);s;s&=s-1)E.push_back(bit(i)|bit(lsb(s)));}for(int i=0;i<n;i++){B[i]=N[i];for(Mask s=A[i];s;s&=s-1)B[i]|=N[lsb(s)];}assert(!(B[0]&bit(1)));if(!triple_free(B))return;rho2++;
  for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)for(int k=j+1;k<n;k++)for(int l=k+1;l<n;l++){Mask hit=N[i]|N[j]|N[k]|N[l];bool ok=true;for(Mask e:E)if(!(hit&e)){ok=false;break;}if(ok)return;}
  cerr<<"COUNTEREXAMPLE n="<<n<<" d1="<<d1<<"\n";for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)if(A[i]&bit(j))cerr<<i<<","<<j<<" ";cerr<<endl;exit(1);
 }
 void extra(int i,int j){if(i==a){for(int k=0;k<a;k++)if(pc(A[2+k])<2)return;ambient_check();return;}if(j==a){if(pc(A[2+i])>=2)extra(i+1,i+2);return;}extra(i,j+1);if(pc(A[2+i])<3&&pc(A[2+j])<3){add(2+i,2+j);extra(i,j+1);del(2+i,2+j);}}
 void groups(vector<Mask> const& bins){for(Mask g=0;g<bit(a);g++)if(pc(g)==d1&&(d1!=d2||(g&1))){fill(A.begin(),A.end(),0);for(auto [i,j]:re)add(2+a+i,2+a+j);for(int i=0;i<a;i++){add((g&bit(i))?0:1,2+i);for(Mask s=bins[i];s;s&=s-1)add(2+i,2+a+lsb(s));}extra(0,1);}}
 void filter(vector<Mask> const& bins){incidence++;vector<Mask>B(u);for(int i=0;i<u;i++){B[i]=R[i]|bit(i);for(Mask s=R[i];s;s&=s-1)B[i]|=R[lsb(s)];}for(Mask b:bins)for(Mask s=b;s;s&=s-1)B[lsb(s)]|=b;if(!triple_free(B))return;
  vector<Mask>C(u+a);for(int e=0;e<(int)re.size();e++){auto [v,w]=re[e];Mask endpoints=bit(v)|bit(w);for(int i=0;i<u;i++)if((R[i]|bit(i))&endpoints)C[i]|=bit(e);for(int i=0;i<a;i++)if(bins[i]&endpoints)C[u+i]|=bit(e);}Mask all=bit(re.size())-1;for(int i=0;i<u+a;i++)for(int j=i;j<u+a;j++)if((C[i]|C[j])==all)return;residualbad++;groups(bins);
 }
 void incidences(int i,vector<Mask> const& bins){if(i==u){filter(bins);return;}int slots=0;Mask avail=0;for(int j=0;j<a;j++){slots+=2-pc(bins[j]);if(pc(bins[j])<2)avail|=bit(j);}int required=0;for(int j=i;j<u;j++)required+=lo[j];if(slots<required)return;
  set<vector<Mask>> next;for(Mask s=avail;s;s=(s-1)&avail){int k=pc(s);if(k<lo[i]||k>hi[i])continue;auto b=bins;for(Mask t=s;t;t&=t-1)b[lsb(t)]|=bit(i);sort(b.begin(),b.end());next.insert(b);}for(auto const&b:next)incidences(i+1,b);
 }
 void types(int left,int start,vector<pair<int,bool>>&parts){if(left==0){int cost=0,off=0;fill(R.begin(),R.end(),0);re.clear();auto red=[&](int i,int j){R[i]|=bit(j);R[j]|=bit(i);re.emplace_back(i,j);};for(auto [m,c]:parts){cost+=(m-(c?0:1)+3)/4;for(int j=0;j<m-1;j++)red(off+j,off+j+1);if(c)red(off,off+m-1);off+=m;}if(cost<=2)return;redtypes++;for(int i=0;i<u;i++){lo[i]=max(1,2-pc(R[i]));hi[i]=3-pc(R[i]);}incidences(0,vector<Mask>(a));return;}
  for(int m=start;m<=left;m++)for(int c=0;c<=1;c++){if(c&&m<3)continue;if(!parts.empty()&&parts.back().first==m&&parts.back().second>c)continue;parts.emplace_back(m,c);types(left-m,m,parts);parts.pop_back();}}
 void run(){vector<pair<int,bool>>p;types(u,1,p);cout<<"n="<<n<<" d1="<<d1<<" d2="<<d2<<" U="<<u<<" redtypes="<<redtypes<<" incidence="<<incidence<<" residualbad="<<residualbad<<" ambient="<<ambient<<" connected="<<connected<<" rho2="<<rho2<<endl;}
};
int main(){for(int n:{15,16})for(int d:{2,3})Search(n,d).run();cout<<"PASS: no counterexample in all four cases"<<endl;}
