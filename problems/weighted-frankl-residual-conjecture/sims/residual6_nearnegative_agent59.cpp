#include <bits/stdc++.h>
using namespace std; using U=uint64_t; using V=uint32_t;
int pc(U x){return __builtin_popcountll(x);} int sb(U x){return __builtin_ctzll(x);} 
const int INF=1000000;
vector<int> order; int a[64],b[64]; U negmask; U base; uint64_t nodes=0,bad=0,fail=0; int t,r,I; int minTotal=INF; U worst=0; set<U> expected, observed;
int sum(U x,int*c){int z=0;while(x){int i=sb(x);x&=x-1;z+=c[i];}return z;}
vector<V> fam[6]; vector<pair<int,int>> gp[6];
void gen(int q,V inc,V rem){if(!rem){fam[q].push_back(inc);int p=0;for(V m=inc;m;m&=m-1)p+=q-2*pc(sb(m));gp[q].push_back({pc(inc),p});return;}int x=31-__builtin_clz(rem);V bit=V(1)<<x;rem^=bit;if(inc&bit){gen(q,inc,rem);return;}gen(q,inc,rem);V next=inc|bit;for(V m=inc;m;m&=m-1)next|=V(1)<<(x&sb(m));gen(q,next,rem);}
// all possible (cardinality, phi) pairs in an intersection-closed fiber
unordered_map<U,vector<pair<int,int>>> fcache[6];
const vector<pair<int,int>>& prof(int q,V A,V M){U key=(U(A)<<32)|M;auto it=fcache[q].find(key);if(it!=fcache[q].end())return it->second;
  vector<pair<int,int>> v; bool seen[33][129]={};for(size_t i=0;i<fam[q].size();i++){V f=fam[q][i];if((f&~A)||(f&M)!=M)continue;auto [g,p]=gp[q][i];if(!seen[g][p+64]){seen[g][p+64]=true;v.push_back({g,p});}}
  assert(!v.empty());return fcache[q].emplace(key,move(v)).first->second;
}
int C[7][7];int comp[64][64];U msk[64];
// R: required trace on shared K (compressed); A: permitted traces.
unordered_map<U,int> boundcache[7];
int bound(int s,V R,V A){ // K has t shared I points and s outside anchor points; t+s<=5.
 U key=(U(R)<<32)|A; // cache indexed by s, t fixed
 auto it=boundcache[s].find(key);if(it!=boundcache[s].end())return it->second;
 // local six-set I plus r outside points; first s outside are in K.
 vector<vector<pair<int,int>>> ff;
 int simple=0,phimin=0;
 for(int B=0;B<(1<<t);B++){
   V allow=0,must=0;for(int X=0;X<(1<<r);X++){
      int p=B|((X&((1<<s)-1))<<t);if(A>>p&1)allow|=V(1)<<X;
      if((X>>s)==0&&(R>>p&1))must|=V(1)<<X;
      if(pc(B)+pc(X)<=1)must|=V(1)<<X;
   }
   assert((must&~allow)==0);
   int v=t-2*pc(B);vector<pair<int,int>> p;int mins=INF,minp=INF;
   int bh[129];fill(bh,bh+129,INF);
   for(auto [g,f]:prof(r,allow,must)){
      int h=f+v*g,z=2*f+v*g; assert(h>=-64&&h<=64);bh[h+64]=min(bh[h+64],z);mins=min(mins,z);minp=min(minp,f);
   }
   for(int h=-64;h<=64;h++)if(bh[h+64]!=INF)p.push_back({h,bh[h+64]});
   simple+=mins;phimin+=minp;ff.push_back(move(p));
 }
 // DP by Hsum, retain minimum score. Total absolute sum <=384, but use tighter dynamic range.
 int d[769],nd[769];fill(d,d+769,INF);d[384]=0;int lo=0,hi=0;
 for(auto& p:ff){fill(nd,nd+769,INF);int nl=384,nh=-384;for(auto [h,z]:p){nl=min(nl,lo+h);nh=max(nh,hi+h);for(int j=lo;j<=hi;j++)if(d[384+j]!=INF){assert(j+h>=-384&&j+h<=384);nd[384+j+h]=min(nd[384+j+h],d[384+j]+z);}}copy(nd,nd+769,d);lo=nl;hi=nh;}
 int v=INF;for(int h=max(0,lo);h<=hi;h++)v=min(v,d[384+h]);
 assert(v!=INF);assert(v>=simple&&v>=phimin);
 boundcache[s][key]=v;return v;
}
int check(U H,int score){int tot=score;
 for(int K=I;K<63;K=(K+1)|I){ // submask includes I
   int s=pc(K)-t;V R=0,P=0;
   for(U m=H;m;m&=m-1){int x=sb(m),c=comp[K][x&K];P|=V(1)<<c;if((x&~K)==0)R|=V(1)<<c;}
   V A=0;int nk=t+s;for(int z=0;z<(1<<nk);z++){
      bool ok=true;for(V m=P;m;m&=m-1){int p=sb(m);if(!(R>>(z&p)&1)){ok=false;break;}}
      if(ok)A|=V(1)<<z;
   }
   int v=bound(s,R,A);tot+=C[r][6-pc(K)]*v;
 }
 return tot;
}
void rec(int idx,U inc,int s,int h,int lower){
 ++nodes;
 if(s+lower>=0)return;
 if(idx==(int)order.size()){
    if(t==0){assert(h<0);observed.insert(inc);++bad;return;}
    if(h>=0){++bad;int tot=check(inc,s);if(tot<minTotal){minTotal=tot;worst=inc;}if(tot<0){++fail;if(fail<5)printf("FAIL t=%d H=%016llx S=%d Hsum=%d group=%d\n",t,(unsigned long long)inc,s,h,tot);}}
    return;
 }
 int x=order[idx];U bit=1ULL<<x;
 if(inc&bit){rec(idx+1,inc,s,h,lower);return;}
 int nextlower=lower-min(0,a[x]);
 rec(idx+1,inc,s,h,nextlower);
 U nc=inc|bit;for(U m=inc;m;m&=m-1)nc|=1ULL<<(x&sb(m));U added=nc^inc;
 int nl=lower-sum(added&negmask,a);rec(idx+1,nc,s+sum(added,a),h+sum(added,b),nl);
}
int main(int argc,char**argv){for(int q=0;q<=5;q++){V m=q==5?~V(0):(V(1)<<(1<<q))-1;gen(q,0,m);printf("q=%d fam=%zu\n",q,fam[q].size());}for(int i=0;i<=6;i++){C[i][0]=C[i][i]=1;for(int j=1;j<i;j++)C[i][j]=C[i-1][j-1]+C[i-1][j];}for(int k=0;k<64;k++)for(int x=0;x<64;x++){int z=0,j=0;for(int p=0;p<6;p++)if(k>>p&1){if(x>>p&1)z|=1<<j;++j;}comp[k][x]=z;}
 for(t=0;t<=5;t++){
 if(argc>1&&t!=atoi(argv[1]))continue;r=6-t;I=(1<<t)-1;base=1;for(int i=0;i<6;i++)base|=1ULL<<(1<<i);
 order.clear();negmask=0;for(int x=0;x<64;x++){b[x]=6-2*pc(x);a[x]=t==0?b[x]:2*b[x]-(t-2*pc(x&I));if(!(base>>x&1))order.push_back(x);if(a[x]<0)negmask|=1ULL<<x;}
 sort(order.begin(),order.end(),[](int x,int y){return pc(x)>pc(y)||(pc(x)==pc(y)&&x>y);});
 if(t==0){
 for(int p=0;p<6;p++){U star=base;for(int x=0;x<64;x++)if(x>>p&1)star|=1ULL<<x;expected.insert(star);vector<int> pairs;for(int x=0;x<64;x++)if(pc(x)==2&&!(x>>p&1))pairs.push_back(x);for(int x:pairs){expected.insert(star|(1ULL<<x));for(int y:pairs)if(y>x)expected.insert(star|(1ULL<<x)|(1ULL<<y));}for(int q=0;q<6;q++)if(q!=p)expected.insert(star&~(1ULL<<(63^(1<<q))));}
 for(int p=0;p<6;p++)for(int q=p+1;q<6;q++){U f=base;int c=(1<<p)|(1<<q);for(int x=0;x<64;x++)if((x&c)==c)f|=1ULL<<x;expected.insert(f);}
 }
 for(auto &m:boundcache)m.clear();nodes=bad=fail=0;minTotal=INF;auto st=chrono::steady_clock::now();rec(0,base,sum(base,a),sum(base,b),sum(negmask,a));if(t==0){assert(expected==observed&&observed.size()==381);printf("PASS negative classification: %zu families, %llu nodes\n",observed.size(),(unsigned long long)nodes);continue;}
 assert(fail==0&&minTotal>0);printf("t=%d nodes=%llu bad=%llu fail=%llu min=%d worst=%016llx secs=%.3f cache=",t,(unsigned long long)nodes,(unsigned long long)bad,(unsigned long long)fail,minTotal,(unsigned long long)worst,chrono::duration<double>(chrono::steady_clock::now()-st).count());for(int s=0;s<r;s++)printf(" %zu",boundcache[s].size());printf(" fiber=%zu\n",fcache[r].size());fflush(stdout);
 }}
