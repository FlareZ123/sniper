// Agent18, C122: exact mixed-colour and joint B/C subset-promotion sieve.
// Input b c s d b0 b1 c0 c1 s0 s1 fB fC m fU (one occupancy row).
// Outputs retained rows, with exact integer exclusions and stage counters.
// Requires the proven order-61 weighted quotient envelope and prior_filter.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <set>
#include <unordered_map>
#include <vector>
using namespace std;
using I=uint64_t;using W=__uint128_t;
constexpr int P=61;
I choose[62][62];int mass[62][62][62];
I C(int n,int k){return k>=0&&n>=k&&n>=0?choose[n][k]:0;}
void initialize(){
 for(int n=0;n<=P;n++){choose[n][0]=choose[n][n]=1;for(int k=1;k<n;k++)choose[n][k]=choose[n-1][k-1]+choose[n-1][k];}
 for(int a=0;a<=P;a++)for(int b=0;b<=P;b++)for(int z=0;z<=P;z++){
   int loss=0;for(int k=1;k<=min(a,b);k++)loss=max(loss,k*(min(P,a+b-k)-z));
   mass[a][b][z]=min({a*b,min(a,b)*z,a*b-loss});
 }
}
int G(int a,int b,int z){assert(min({a,b,z})>=0&&max({a,b,z})<=P);return mass[a][b][z];}
I key(initializer_list<int> v){I k=0;for(int x:v){assert(x>=0&&x<128);k=(k<<7)|x;}return k;}
unordered_map<I,bool> qcache;
bool prime_filter(int b,int c,int s,int T){
 if(T<=0)return true;
 I k0=key({b,c,s,T});auto it=qcache.find(k0);if(it!=qcache.end())return it->second;
 int t=(T+1)/2,g=c-t,u=P-s,ex=s-2*b-c+1;
 auto check=[&](){
   if(t>min(c,u)||T>2*c-1)return false;
   if(43*b*T>234*s)return false;
   if(43*b*T==234*s&&!(b==13&&c==10&&s==43))return false;
   if(22*b*t>63*s)return false;
   if(7*b*t>=20*s&& !((b==12&&c==10&&s==42)||(b==14&&c==9&&s==44)))return false;
   if(c*t>G(c,c,u))return false;
   if(ex<=2&&min(b,u)>=ex+3&&t>ex+1)return false;
   if((min(P,2*c-1)-1)*max(0,2*t-u)>c*(c-1))return false;
   for(int l=max(1,g+1);l<=c;l++)for(int k=max(1,g);k<=min(b,c);k++){
     int r=l*min(P,2*c-l),e=k*min(P,b+c-k);
     if(2*g*(l-g)<=k*l&&k*r+2*(l-g)*e>k*l*P)return false;
     if(k>=2*g&&g*(k+l)<=k*l&&k*r+2*l*e>k*l*P)return false;
   }
   if(2*t-u>g){
     int r=min(P,2*c-1);
     if(r+min(P,b+c-1)>P)return false;
     for(int k=max(1,2*g);k<=min(b,c);k++)if(2*min(P,b+c-k)>P-r)return false;
     if(2*b*c>(P-r)*max(min(b,c),2*g))return false;
   }
   if(s>=3*b+c-2)return true;
   int h=s-b-c-t;if(h<0)return false;int lb=1;
   for(int k=1;k<=min(b,c);k++)lb=max(lb,(max(0,k*(k*min(P,2*b-k)+k*min(P,b+c-k))-k*k*s)+b*c-1)/(b*c));
   for(int l=lb;l<b;l++){
     int z=min(u,s-b-c-l+1);if(z<t)continue;
     for(int m=1;m<=min(c,b-l);m++){
       int w=b-l-m;if(w>h)continue;int y=min(c,t+h-w);
       if(y>=t&&m*t<=G(m,y,z))return true;
     }
   }
   return false;
 };
 return qcache.emplace(k0,check()).first->second;
}
// Least possible number of singleton S labels hit by a promotion. Empty
// quotient colour is never used. A returned z+1 means no possible hit count.
// mc retained mixed C projections each have good partners only among the
// r retained pure singleton C projections, at labels in Z minus J.
unordered_map<I,int> lcache;
int lower(int b,int c,int fs,int z,int d0,int fc,int mc,int r,int dm){
 assert(b>0&&c>0);d0=max(0,d0);dm=max(0,dm);
 I k=key({b,c,fs,z,d0,fc,mc,r,dm});auto it=lcache.find(k);if(it!=lcache.end())return it->second;
 int out=z+1;
 for(int j=max(0,min(P,2*b+c-1)-fs);j<=z;j++){
   int D=max(0,d0-j),T=max(D,2*(D-fc)),t=(T+1)/2;
   if(T>2*c-1)continue;
   if(mc&&mc*max(0,dm-j)>G(mc,r,z-j))continue;
   for(int s=max(min(P,2*b+c-1),(43*b*T+233)/234);s<=min(P,fs+j);s++){
     if(mc*max(t,dm-j)+(c-mc)*t>G(c,c,P-s))continue;
     if(!prime_filter(b,c,s,T))continue;
     out=j;break;
   }
   if(out==j)break;
 }
 return lcache.emplace(k,out).first->second;
}
// Cardinalities of independent B choices in a maximal matching; one
// possible unmatched vertex. Loops are excluded from n before this call.
I independent(int n,int k){
 if(k<0||k>n)return 0;int e=n/2;
 I x=k<=e?C(e,k)*(I(1)<<k):0;
 if(n%2&&k>=1&&k-1<=e)x+=C(e,k-1)*(I(1)<<(k-1));
 return x;
}
I crossind(int n0,int n1,int k0,int k1){
 if(k0<0||k1<0||k0>n0||k1>n1)return 0;
 if(n0<=n1)return C(n0,k0)*C(n1-k0,k1);
 return C(n1,k1)*C(n0-k1,k0);
}
// Exact maximum hit bound by minimizing avoidance over all possible
// disjoint BC pair counts, adding every possible BB matching edge.
// This allows arbitrary per-label matching patterns, so it is an upper
// bound even when no such patterns can coexist across distinct labels.
unordered_map<I,I> ecache,ocache;
I evenavoid(int n,int c,int k,int r,int L){
 if(L>n)return C(n,k)*C(c,r); // impossible loop case never chosen
 I ky=key({n,c,k,r,L});auto it=ecache.find(ky);if(it!=ecache.end())return it->second;
 I best=C(n,k)*C(c,r);
 for(int a=0;a<=min(n-L,c);a++){
   I count=0;for(int j=0;j<=min(a,k);j++)count+=C(a,j)*independent(n-L-a,k-j)*C(c-j,r);
   best=min(best,count);
 }
 return ecache.emplace(ky,best).first->second;
}
I oddavoid(int n0,int n1,int c0,int c1,int k0,int k1,int r0,int r1){
 I ky=key({n0,n1,c0,c1,k0,k1,r0,r1});auto it=ocache.find(ky);if(it!=ocache.end())return it->second;
 I best=C(n0,k0)*C(n1,k1)*C(c0,r0)*C(c1,r1);
 for(int a0=0;a0<=min(n0,c1);a0++)for(int a1=0;a1<=min(n1,c0);a1++){
   I count=0;
   for(int j0=0;j0<=min(a0,k0);j0++)for(int j1=0;j1<=min(a1,k1);j1++)
     count+=C(a0,j0)*C(a1,j1)*crossind(n0-a0,n1-a1,k0-j0,k1-j1)*C(c1-j0,r1)*C(c0-j1,r0);
   best=min(best,count);
 }
 if(ocache.size()>1500000)ocache.clear();
 return ocache.emplace(ky,best).first->second;
}
// Exact subset count containing one or two prescribed vertices in a group.
I prescribed(const array<int,6>& n,const array<int,6>& k,int a,int b=-1){
 I v=1;for(int i=0;i<6;i++){int j=(a==i)+(b==i);v*=C(n[i]-j,k[i]-j);}return v;
}
W unioncap(const array<int,6>& n,const array<int,6>& k,int z0,int z1){
 // groups: pure B0,B1, pure C0,C1, mixed B0,B1. Mixed B is
 // full in A, so no BB term involving it can hit a singleton label.
 W bc=0;
 for(int i=0;i<2;i++)for(int j=0;j<2;j++){
   int z=(i==j?z0:z1),a=G(n[i],n[2+j],z),b=G(n[4+i],n[2+j],z);
   I x=prescribed(n,k,i,2+j),y=prescribed(n,k,4+i,2+j);
   W v=W(a)*x+W(b)*y;
   // A second cap on the combined incidence, allocating largest weight first.
   int tot=G(n[i]+n[4+i],n[2+j],z);
   W w=x>=y?W(min(tot,a))*x+W(min(b,max(0,tot-a)))*y:W(min(tot,b))*y+W(min(a,max(0,tot-b)))*x;
   bc+=min(v,w);
 }
 int a=G(n[0],n[0],z0),b=G(n[1],n[1],z0);
 I x0=prescribed(n,k,0),x1=prescribed(n,k,1),y0=prescribed(n,k,0,0),y1=prescribed(n,k,1,1);
 W ev=0;
 for(int l0=0;l0<=min({n[0],z0,a});l0++)for(int l1=0;l1<=min({n[1],z0-l0,b});l1++)
   ev=max(ev,W(l0)*x0+W(l1)*x1+W((a-l0)/2)*y0+W((b-l1)/2)*y1);
 return bc+ev+W(G(n[0],n[1],z1))*prescribed(n,k,0,1);
}
W matchcap(int n0,int n1,int c0,int c1,int k0,int k1,int r0,int r1,int z0,int z1){
 I M=C(n0,k0)*C(n1,k1)*C(c0,r0)*C(c1,r1);
 I a=evenavoid(n0,c0,k0,r0,0),b=evenavoid(n1,c1,k1,r1,0);
 I base=M-a*b, e0=0,e1=0;
 if(n0)e0=M-evenavoid(n0,c0,k0,r0,1)*b-base;
 if(n1)e1=M-a*evenavoid(n1,c1,k1,r1,1)-base;
 // Each pure B position has just one doubled label, so across even labels
 // at most n0 and n1 may use loops of the corresponding type.
 int cap0=n0,cap1=n1,rem=z0;W ev=W(z0)*base;
 if(e0<e1){swap(e0,e1);swap(cap0,cap1);}
 int take=min(rem,cap0);ev+=W(take)*e0;rem-=take;take=min(rem,cap1);ev+=W(take)*e1;
 return ev+W(z1)*(M-oddavoid(n0,n1,c0,c1,k0,k1,r0,r1));
}
struct Row{int b,c,s,d,b0,b1,c0,c1,s0,s1,fb,fc,m,fu;};
long long tests=0,unionclosed=0,matchclosed=0,nopossible=0;
bool choice(const Row&r,const array<int,6>&n,const array<int,6>&k,int fs,int z0,int z1,bool usematch){
 int kt=k[0]+k[1],rt=k[2]+k[3],mt=k[4]+k[5],mc=r.m-mt,lossC=n[2]+n[3]-rt;
 int b=r.fb+kt+mt,c=r.fc+mc+rt,z=z0+z1;
 if(!b||!c)return false;
 int L=lower(b,c,fs,z,r.d-lossC-mt,r.fc,mc,rt,r.d-lossC);
 if(!L)return false;
 tests++;
 if(L>z){nopossible++;return true;}
 I M=1;for(int i=0;i<6;i++)M*=C(n[i],k[i]);assert(M);
 if(unioncap(n,k,z0,z1)<W(M)*L){unionclosed++;return true;}
 if(usematch&&!mt&&matchcap(n[0],n[1],n[2],n[3],k[0],k[1],k[2],k[3],z0,z1)<W(M)*L){matchclosed++;return true;}
 return false;
}
// For an actual split of mixed fibres, every selected subset-size test is
// necessary. Deliberately test only a bounded family of deletion sizes:
// failure to find an exclusion RETAINS the row.
int split_exclusion(const Row&r,int m0,int m1,int fs,int z0,int z1){
 array<int,6> n={r.b0-r.fb-m0,r.b1-r.fb-m1,r.c0-r.fc-m1,r.c1-r.fc-m0,m0,m1};
 for(int x:n)if(x<0)return -1;
 assert(n[0]+n[1]+n[2]+n[3]+n[4]+n[5]<=P);
 // First: pure B promotion with all C kept (new for m>0).
 if(r.m)for(int k0=n[0];k0>=0;k0--)for(int k1=n[1];k1>=0;k1--)
   if(choice(r,n,{k0,k1,n[2],n[3],0,0},fs,z0,z1,true))return 1;
 // Joint B/C promotion. Delete up to three pure C lifts, or all if
 // another C projection remains. Each is a genuine subset choice.
 vector<array<int,2>> retains;
 for(int a=0;a<=min(3,n[2]);a++)for(int b=0;b<=min(3-a,n[3]);b++)if(a+b)retains.push_back({n[2]-a,n[3]-b});
 if(r.fc+r.m>0&&n[2]+n[3]>3)retains.push_back({0,0});
 for(auto q:retains)for(int k0=n[0];k0>=0;k0--)for(int k1=n[1];k1>=0;k1--)
   if(choice(r,n,{k0,k1,q[0],q[1],0,0},fs,z0,z1,true))return 2;
 // Allow some mixed fibres to be assigned to B, removing their C lifts.
 // The pure-B BB matching does not include them. Use exact union cap.
 if(r.m)for(int t0=0;t0<=m0;t0++)for(int t1=0;t1<=m1;t1++)if(t0+t1){
   for(int k0=n[0];k0>=max(0,n[0]-3);k0--)for(int k1=n[1];k1>=max(0,n[1]-3);k1--)
     if(choice(r,n,{k0,k1,n[2],n[3],t0,t1},fs,z0,z1,false))return 3;
   for(auto q:retains)if(choice(r,n,{n[0],n[1],q[0],q[1],t0,t1},fs,z0,z1,false))return 3;
 }
 return 0;
}
int main(){
 initialize();Row r;long long total=0,keep=0;map<int,long long> reasons;set<array<int,4>> allgroups,retgroups;set<array<int,8>> allprofiles,retprofiles;
 while(cin>>r.b>>r.c>>r.s>>r.d>>r.b0>>r.b1>>r.c0>>r.c1>>r.s0>>r.s1>>r.fb>>r.fc>>r.m>>r.fu){
   total++;int fs=r.s-P+r.fu,z0=r.s0-fs,z1=r.s1-fs;
   assert(min({fs,z0,z1})>=0&&fs+z0+z1<=P);
   array<int,4> group={r.b,r.c,r.s,r.d};array<int,8> profile={r.b,r.c,r.s,r.d,r.fb,r.fc,r.m,r.fu};
   allgroups.insert(group);allprofiles.insert(profile);
   bool survives=false;int reason=0;
   for(int m0=0;m0<=r.m;m0++){
     int e=split_exclusion(r,m0,r.m-m0,fs,z0,z1);
     if(e==0){survives=true;break;}if(e>0)reason=max(reason,e);
   }
   if(survives){
     keep++;retgroups.insert(group);retprofiles.insert(profile);
     cout<<r.b<<" "<<r.c<<" "<<r.s<<" "<<r.d<<" "<<r.b0<<" "<<r.b1<<" "<<r.c0<<" "<<r.c1<<" "<<r.s0<<" "<<r.s1<<" "<<r.fb<<" "<<r.fc<<" "<<r.m<<" "<<r.fu<<"\n";
   }else reasons[reason]++;
   if(total%10000==0)cerr<<"progress "<<total<<" retained "<<keep<<" tests "<<tests<<"\n";
 }
 cerr<<"TOTAL "<<total<<" KEEP "<<keep<<" EXCLUDED "<<total-keep<<" GROUPS "<<allgroups.size()<<" -> "<<retgroups.size()<<" PROFILES "<<allprofiles.size()<<" -> "<<retprofiles.size()<<"\n";
 for(auto [r,n]:reasons)cerr<<"reason "<<r<<" rows "<<n<<"\n";
 cerr<<"tests "<<tests<<" union "<<unionclosed<<" matching "<<matchclosed<<" impossible "<<nopossible<<"\n";
}
