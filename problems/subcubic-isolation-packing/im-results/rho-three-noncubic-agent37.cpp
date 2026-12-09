#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <utility>
#include <vector>
using namespace std;using Mask=uint32_t;
int pc(Mask x){return __builtin_popcount(x);}int lsb(Mask x){return __builtin_ctz(x);}Mask bit(int i){return Mask(1)<<i;}
struct Search{
 int n,l,a,u;array<int,3>d,begin,end;vector<int>grp;vector<Mask>R,B,A,base;vector<pair<int,int>>re;vector<int>L,udeg;vector<Mask>subs[4];
 uint64_t redtypes=0,nodes=0,incidence=0,residualbad=0,ambient=0,connected=0,rho3=0,good=0;int lowtype=1,hightype=1000000;
 Search(int N,int low):n(N),l(low),a(9-low),u(n-3-a),grp(a),R(u),B(u),A(n),base(u),L(u),udeg(u){int pos=0;for(int g=0;g<3;g++){d[g]=(g<l?2:3);begin[g]=pos;for(int j=0;j<d[g];j++)grp[pos++]=g;end[g]=pos;}assert(pos==a);for(Mask m=1;m<bit(a);m++)if(pc(m)<=3)subs[pc(m)].push_back(m);}
 bool has_ind(vector<Mask>const&b,Mask P,int k){if(k==0)return true;if(pc(P)<k)return false;while(P){int i=lsb(P);P^=bit(i);if(has_ind(b,P&~b[i],k-1))return true;if(pc(P)<k)break;}return false;}
 void add(int i,int j){assert(i!=j&&!(A[i]&bit(j)));A[i]|=bit(j);A[j]|=bit(i);}void del(int i,int j){A[i]^=bit(j);A[j]^=bit(i);}
 bool cover6(vector<Mask>const&N){for(Mask m=(1u<<6)-1;m<bit(n);){Mask hit=0;for(Mask s=m;s;s&=s-1)hit|=N[lsb(s)];Mask miss=(bit(n)-1)&~hit;bool ok=true;for(Mask s=miss;s;s&=s-1)if(A[lsb(s)]&miss){ok=false;break;}if(ok)return true;Mask c=m&-m,r=m+c;if(!r)break;m=(((r^m)>>2)/c)|r;}return false;}
 void ambient_check(){ambient++;Mask seen=1,old=0;while(seen!=old){old=seen;for(Mask s=seen;s;s&=s-1)seen|=A[lsb(s)];}if(pc(seen)!=n)return;connected++;
  vector<Mask>N(n),b(n);for(int i=0;i<n;i++){assert(pc(A[i])>=2&&pc(A[i])<=3);N[i]=A[i]|bit(i);}for(int i=0;i<n;i++){b[i]=N[i];for(Mask s=A[i];s;s&=s-1)b[i]|=N[lsb(s)];}Mask lowballs=0;for(int j=0;j<l;j++){if(pc(b[j])<n-16)return;lowballs|=b[j];}for(int i=0;i<n;i++)if(pc(A[i])==2&&!(lowballs&bit(i)))return;
  assert(!(b[0]&(bit(1)|bit(2)))&&!(b[1]&bit(2)));if(has_ind(b,bit(n)-1,4))return;rho3++;
  if(cover6(N)){good++;return;}
  cerr<<"COUNTEREXAMPLE n="<<n<<" low="<<l<<"\n";for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)if(A[i]&bit(j))cerr<<i<<","<<j<<" ";cerr<<endl;exit(1);
 }
 void extra(int i){if(i==a){ambient_check();return;}int deg=pc(A[3+i]),needmin=max(0,2-deg),needmax=3-deg;Mask avail=0;for(int j=i+1;j<a;j++)if(pc(A[3+j])<3)avail|=bit(j);if(n==23&&grp[i]<l)needmin=needmax;for(Mask m=avail;;m=(m-1)&avail){int k=pc(m);if(k>=needmin&&k<=needmax){for(Mask t=m;t;t&=t-1)add(3+i,3+lsb(t));extra(i+1);for(Mask t=m;t;t&=t-1)del(3+i,3+lsb(t));}if(!m)break;}}
 void filter(vector<Mask>const&bins){incidence++;vector<Mask>C(u+a);for(int e=0;e<(int)re.size();e++){auto[v,w]=re[e];Mask ep=bit(v)|bit(w);for(int i=0;i<u;i++)if((R[i]|bit(i))&ep)C[i]|=bit(e);for(int i=0;i<a;i++)if(bins[i]&ep)C[u+i]|=bit(e);}Mask all=bit((int)re.size())-1;for(int i=0;i<u+a;i++)for(int j=i;j<u+a;j++)for(int k=j;k<u+a;k++)if((C[i]|C[j]|C[k])==all)return;residualbad++;
  fill(A.begin(),A.end(),0);for(auto [i,j]:re)add(3+a+i,3+a+j);for(int i=0;i<a;i++){add(grp[i],3+i);for(Mask s=bins[i];s;s&=s-1)add(3+i,3+a+lsb(s));}extra(0);
 }
 void inc(int i,vector<Mask>const&bins){nodes++;if(i==u){filter(bins);return;}int slots=0;Mask avail=0;for(int j=0;j<a;j++){slots+=2-pc(bins[j]);if(pc(bins[j])<2)avail|=bit(j);}int required=0;for(int j=i;j<u;j++)required+=max(1,2-udeg[j]);if(slots<required)return;
  int lo=max(1,2-udeg[i]),hi=3-udeg[i];Mask prior=bit(i)-1;Mask origB=B[i];for(int k=lo;k<=hi;k++)for(Mask s:subs[k]){if(s&~avail)continue;int gmask=0;bool canonical=true;Mask cf=base[i]&prior;for(Mask t=s;t;t&=t-1){int j=lsb(t);if(j>begin[grp[j]]&&bins[j]==bins[j-1]&&!(s&bit(j-1))){canonical=false;break;}gmask|=1<<grp[j];cf|=bins[j];}if(!canonical)continue;if(k+udeg[i]==2&&!(gmask&((1<<l)-1)))continue;
   bool ok=true;Mask notcf=prior&~cf;for(Mask t=notcf;t&&ok;t&=t-1){int j=lsb(t);int gj=gmask|L[j];if(pc(gj)<2){ok=false;break;}Mask tt=(t&(t-1))&~B[j];for(Mask z=tt;z;z&=z-1){int h=lsb(z);if(pc(gj|L[h])<3||((z&(z-1))&~B[h])){ok=false;break;}}}if(!ok)continue;
   vector<Mask>nb=bins;for(Mask t=s;t;t&=t-1)nb[lsb(t)]|=bit(i);for(int g=0;g<3;g++)sort(nb.begin()+begin[g],nb.begin()+end[g]);L[i]=gmask;B[i]=base[i]|cf;for(Mask t=cf&~base[i];t;t&=t-1)B[lsb(t)]|=bit(i);inc(i+1,nb);for(Mask t=cf&~base[i];t;t&=t-1)B[lsb(t)]^=bit(i);B[i]=origB;
  }
 }
 void types(int left,int start,vector<pair<int,bool>>&parts){if(left==0){int cost=0,off=0;fill(R.begin(),R.end(),0);re.clear();auto red=[&](int i,int j){R[i]|=bit(j);R[j]|=bit(i);re.emplace_back(i,j);};for(auto [m,c]:parts){cost+=(m-(c?0:1)+3)/4;for(int j=0;j<m-1;j++)red(off+j,off+j+1);if(c)red(off,off+m-1);off+=m;}if(cost<=3)return;redtypes++;if(redtypes<(uint64_t)lowtype||redtypes>(uint64_t)hightype)return;for(int i=0;i<u;i++){udeg[i]=pc(R[i]);base[i]=R[i]|bit(i);for(Mask s=R[i];s;s&=s-1)base[i]|=R[lsb(s)];}B=base;inc(0,vector<Mask>(a));cerr<<"type "<<redtypes<<" finished; ";for(auto[m,c]:parts)cerr<<(c?"C":"P")<<m<<" ";cerr<<"nodes="<<nodes<<" inc="<<incidence<<" bad="<<residualbad<<" ambient="<<ambient<<" rho3="<<rho3<<" good="<<good<<endl;return;}for(int m=start;m<=left;m++)for(int c=0;c<=1;c++){if(c&&m<3)continue;if(!parts.empty()&&parts.back().first==m&&parts.back().second>c)continue;parts.emplace_back(m,c);types(left-m,m,parts);parts.pop_back();}}
 void run(){vector<pair<int,bool>>p;types(u,1,p);cout<<"n="<<n<<" low="<<l<<" U="<<u<<" redtypes="<<redtypes<<" nodes="<<nodes<<" incidence="<<incidence<<" residualbad="<<residualbad<<" ambient="<<ambient<<" connected="<<connected<<" rho3="<<rho3<<" good="<<good<<endl;}
};
int main(int argc,char**argv){for(int n:{22,23})for(int l:{1,2})if((argc<2||atoi(argv[1])==n)&&(argc<3||atoi(argv[2])==l)){Search s(n,l);if(argc>3)s.lowtype=atoi(argv[3]);if(argc>4)s.hightype=atoi(argv[4]);s.run();}cout<<"PASS"<<endl;}
