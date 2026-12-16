// Exact lower/upper certificates for the early-read / alphabet tradeoff.
#define main previous_exact_main
#include "early-read-exact-agent78.cpp"
#undef main
#include <bitset>
#include <map>
#include <set>
using B=bitset<400>;
const vector<int> alignedRep={4,20,22,24,30,31,32,41,42,44,50,60};
const vector<int> activeRep={20,22,24,30,31,32,41,42,50,60};
const vector<int> upperRep={22,30,32,42,50};
const vector<int> menu={22,30,38,42,58,32,48,50,31,39,41,49};
int tr(int b){return b%9*9+b/9;}
int loc(int n,int b){return b/9*n+b%9;}
B full(int n,bool near){B v;for(int z=0;z<n*n;z++)if(z!=4*n+4&&(!near||max(z/n,z%n)<17))v.set(z);return v;}
B trans(B b,int n){B v;for(int z=0;z<n*n;z++)if(b[z])v.set(z%n*n+z/n);return v;}
map<int,B> census(int n,bool strong,const vector<int>&reps,bool near){
 G g(n,strong);map<int,B> d;
 for(int b:reps){auto r=classify(g,4*n+4,loc(n,b),n*n,near);assert(r.exhausted);
 B m;for(int z:r.bad)m.set(z);assert(m.count()==r.count);
 d[b]=m;d[tr(b)]=trans(m,n);
 cout<<"census "<<n<<" "<<strong<<" "<<b<<" bad="<<r.count<<" calls="<<r.calls<<endl;}
 return d;
}
void subsets(const vector<B>&d,int start,int k,B v,array<int,13>&best){
 best[k]=min(best[k],int(v.count()));if(k==12)return;
 for(int i=start;i<int(d.size());i++)subsets(d,i+1,k+1,v&d[i],best);
}
array<int,13> minima(const map<int,B>&d,B all){
 vector<B> a;for(auto [b,m]:d)if(m!=all)a.push_back(m);
 array<int,13> best;best.fill(401);subsets(a,0,0,all,best);
 for(int k=1;k<=12;k++)best[k]=min(best[k],best[k-1]);return best;
}
void strongSmall(int n){
 if(n==10){auto d=census(n,true,upperRep,false);B v=full(n,false);
 const int want[]={0,0,27,18,12,6,4,2,0};
 for(int k=1;k<=8;k++){v&=d.at(menu[k-1]);if(k>=2)assert(v.count()==want[k]);}
 }else{auto d=census(n,true,{22,30},false);assert((d.at(22)&d.at(30)).count()==n+21);}
 cout<<"PASS strong "<<n<<endl;
}
void weakSmall(int n){
 vector<int> reps=alignedRep;
 if(n==9){G g(n,false);reps.clear();for(int b:g.P)if(b!=40&&b/9<=b%9)reps.push_back(b);}
 auto d=census(n,false,reps,false);B all=full(n,false);
 for(int b:alignedRep)if(find(activeRep.begin(),activeRep.end(),b)==activeRep.end())assert(d.at(b)==all);
 if(n==9){for(auto [b,m]:d)if(find(alignedRep.begin(),alignedRep.end(),b)==alignedRep.end()&&find(alignedRep.begin(),alignedRep.end(),tr(b))==alignedRep.end())assert(m==all);}
 auto best=minima(d,all);
 assert(best[2]==(n<=10?27:n+21));
 if(n==9||n==11){
 const int small[]={0,0,27,18,12,6,4,2,0,0,0,0,0};
 const int large[]={0,0,32,22,16,10,8,6,4,3,2,1,0};
 for(int k=2;k<=12;k++)assert(best[k]==(n==9?small[k]:large[k]));}
 cout<<"PASS weak "<<n<<" min2="<<best[2]<<endl;
}
// For each aligned opening, a profile's minimal end deficit over its anchors.
array<int,36> deficits(int b){
 int i=b/9,j=b%9,s=i-4,t=j-4;vector<pair<int,int>> A;
 if(!s){for(int r:{4-abs(t),4+abs(t)})for(int c:{4,j})A.push_back({r,c});}
 else if(!t){for(int r:{4,i})for(int c:{4-abs(s),4+abs(s)})A.push_back({r,c});}
 else {assert(abs(s)==abs(t));A={{i,4},{4,j}};}
 array<int,36> d;d.fill(99);
 for(auto [r,c]:A){d[1+r]=min(d[1+r],max(0,r-c));d[10+c]=min(d[10+c],max(0,c-r));d[27+r-c]=0;}
 for(int x:d)assert(x==99||x<=4);return d;
}
int profile(int i,int j){if(i<9)return i+1;if(j<9)return j+10;if(abs(i-j)<=8)return 27+i-j;return 0;}
int farcount(const array<int,36>&a,const array<int,36>&b,int m){
 int z=0;for(int q=0;q<36;q++)if(a[q]<99&&b[q]<99)z+=max(0,m-max(a[q],b[q]));return z;
}
bool badRoot(G&g,int b,int z){
 int a=4*g.n+4,u=loc(g.n,b);W x=bit(g.pos[a])|bit(g.pos[u]);
 g.memo.clear();g.calls=0;
 vector<int> order;auto&p=g.pairs[a*g.N+u];for(int k=0;k<p.k;k++)for(int c:p.other[k])order.push_back(c);
 for(int c=0;c<g.N;c++)order.push_back(c);
 for(int c:order)if(c!=a&&c!=u&&c!=z){array<int,7>o{};o[0]=min(c,z);o[1]=max(c,z);if(!g.win(x,o,2,5)){cout<<"extra b="<<b<<" z="<<z/g.n<<","<<z%g.n<<" O2="<<c/g.n<<","<<c%g.n<<" calls="<<g.calls<<endl;return true;}}
 return false;
}
void large(){
 auto d=census(20,false,alignedRep,true);G g(20,false);
 map<pair<int,int>,pair<int,int>> extra={
 {{4,20},{2,17}},{{4,56},{6,17}},{{20,36},{2,17}},{{20,44},{2,17}},{{20,76},{2,17}},
 {{24,36},{2,17}},{{24,39},{17,17}},{{24,44},{2,17}},{{31,56},{17,17}},{{56,76},{6,17}}};
 set<pair<int,int>> used;
 for(auto [b,Bb]:d)for(auto [c,Bc]:d)if(b<c){
 auto u=deficits(b),v=deficits(c);int nr=0;for(int q=0;q<36;q++)nr+=(u[q]<99&&v[q]<99);assert(nr>=1);
 int nc=(Bb&Bc).count(),f3=farcount(u,v,3),f4=farcount(u,v,4);
 assert(nc+f3>=41&&nc+f4>=42);
 if(f3<2||f4<3){assert(f3==1&&f4==2);auto ij=extra.at({b,c});used.insert({b,c});
 int q=profile(ij.first,ij.second);assert(u[q]==99||v[q]==99);
 int z=ij.first*20+ij.second;assert(badRoot(g,b,z)&&badRoot(g,c,z));}
 else assert(f3>=2&&f4>=3);
 }
 assert(used.size()==extra.size());cout<<"PASS all large two-class lower bounds"<<endl;
}
int main(int argc,char**argv){
 assert(argc>=2);int n=atoi(argv[1]);
 if(n==20){large();return 0;}
 if(argc==3){assert(n>=10&&n<=17);strongSmall(n);return 0;}
 assert(n>=9&&n<=19);weakSmall(n);
}
