#include <algorithm>
#include <array>
#include <bitset>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <set>
#include <numeric>
#include <chrono>
#include <cassert>
using namespace std;
constexpr int N=11,L=5,M=462,K=220;
using BS=bitset<M>; using Row=array<uint8_t,K>; using Multi=array<uint8_t,M>;
struct Data {
 vector<int> blocks,subs; int id[1<<N]; array<BS,K> mask; array<array<uint8_t,55>,M> pat;
 Data(){fill(id,id+(1<<N),-1);for(int m=0;m<(1<<N);m++){int k=__builtin_popcount((unsigned)m);if(k==5){id[m]=blocks.size();blocks.push_back(m);}if(k<=5)subs.push_back(m);}sort(subs.begin(),subs.end(),[](int a,int b){int x=__builtin_popcount((unsigned)a),y=__builtin_popcount((unsigned)b);return x!=y?x<y:a<b;});assert(blocks.size()==M);for(int z=0;z<M;z++){int m=blocks[z],p=0;for(int j=1;j<N;j++)for(int i=0;i<j;i++){int t=4*p+((m>>i)&1)+2*((m>>j)&1);pat[z][p++]=t;mask[t].set(z);}}}
 Row moments(const Multi &e){Row r{};for(int z=0;z<M;z++)if(e[z])for(int t:pat[z])r[t]+=e[z];return r;}
 Multi expect(int p,int q,int r,int s){Multi e{};for(int x=0;x<M;x++){int m=blocks[x];e[x]=(!(m&p))+(!(m&q))+(m==r)+(m==s);}return e;}
}D;
struct Search{
 vector<Multi> sols; uint64_t nodes=0; bool abort=false; uint64_t lim; Multi cur{}; int maxsol;
 Search(uint64_t lim_,int ms):lim(lim_),maxsol(ms){}
 void go(Row r,BS a,int need){if(abort)return;nodes++;if(nodes>lim){abort=true;return;}if(!need){for(int x:r)assert(!x);sols.push_back(cur);if((int)sols.size()>=maxsol)abort=true;return;}
   for(int t=0;t<K;t++)if(!r[t])a&=~D.mask[t];
   int best=1000,p=-1;BS opts;
   for(int t=0;t<K;t++)if(r[t]){BS b=a&D.mask[t];int k=b.count();if(!k)return;if(k<best){best=k;p=t;opts=b;if(k==1)break;}}
   assert(p>=0);int nforce=best==1?r[p]:1;
   for(int z=0;z<M&&!abort;z++)if(opts[z]){
      Row u=r;bool ok=true;for(int t:D.pat[z])if(u[t]<nforce){ok=false;break;}else u[t]-=nforce;
      if(ok){cur[z]+=nforce;go(u,a,need-nforce);cur[z]-=nforce;}a.reset(z);
   }
 }
 void run(const Row&r,int n){BS a;a.set();go(r,a,n);}
 void run(const Multi&e){run(D.moments(e),accumulate(e.begin(),e.end(),0));}
};
// Necessary d=(D-I)^{-1}(eA-eB), plus exact maximality constraints.
bool compatible(const Multi &a,const Multi&b,int x,int y){
 int f[1<<N]{},d[1<<N]{};
 for(int z=0;z<M;z++){int w=(int)a[z]-b[z];if(w){int s=D.blocks[z];for(int t=s;;t=(t-1)&s){f[t]+=w;if(!t)break;}}}
 for(int s:D.subs){int j=__builtin_popcount((unsigned)s),v=f[s];if(s){for(int t=(s-1)&s;;t=(t-1)&s){v-=(L+1-j)*((__builtin_popcount((unsigned)t)&1)?-1:1)*d[t];if(!t)break;}}int c=((j&1)?-1:1)*(L+1-j)-1;if(v%c)return false;d[s]=v/c;}
 array<int,M> A,B;A.fill(-1);B.fill(-1);
 for(int z=0;z<M;z++){int x=d[D.blocks[z]];if(x<-1||x>1)return false;if(x==1){A[z]=1;B[z]=0;}else if(x==-1){A[z]=0;B[z]=1;}if(b[z]){if(A[z]==1)return false;A[z]=0;}if(a[z]){if(B[z]==1)return false;B[z]=0;}if(!x){if(A[z]==0||B[z]==0)A[z]=B[z]=0;}}
 auto setv=[](int&v,int x,bool&changed){if(v>=0)return v==x;v=x;changed=true;return true;};
 bool ch=true;while(ch){ch=false;for(int z=0;z<M;z++){
   int x=d[D.blocks[z]];if(!x){if(A[z]>=0&&!setv(B[z],A[z],ch))return false;if(B[z]>=0&&!setv(A[z],B[z],ch))return false;}
   int comp=((1<<N)-1)^D.blocks[z];int nei[6],n=0;for(int t=comp;t;t&=t-1)nei[n++]=D.id[comp^(t&-t)];assert(n==6);
   auto propagate=[&](array<int,M>&u,int &v,int target){int lo=max(v,0),hi=(v<0?1:v);for(int i:nei){lo+=max(u[i],0);hi+=(u[i]<0?1:u[i]);}if(target<lo||target>hi)return false;if(target==lo||target==hi){int val=target==hi?1:0;if(v<0&&!setv(v,val,ch))return false;for(int i:nei)if(u[i]<0&&!setv(u[i],val,ch))return false;}return true;};
   if(!propagate(A,B[z],a[z]+1)||!propagate(B,A[z],b[z]+1))return false;
   if(A[z]==1){for(int i:nei)if(!setv(B[i],0,ch))return false;}if(B[z]==1){for(int i:nei)if(!setv(A[i],0,ch))return false;}
 }}
 int alo=0,ahi=0,blo=0,bhi=0;for(int z=0;z<M;z++){alo+=max(A[z],0);ahi+=A[z]<0?1:A[z];blo+=max(B[z],0);bhi+=B[z]<0?1:B[z];}return alo<=66+x&&66+x<=ahi&&blo<=66+y&&66+y<=bhi;
}
vector<array<int,4>> types;int counts[16],mode=2;
void gen(int i,int n,array<int,4> d){if(i==16){if(n||accumulate(d.begin(),d.end(),0))return;array<int,4>p{};int x=0;for(int t=0;t<16;t++)for(int j=0;j<counts[t];j++,x++)for(int a=0;a<4;a++)if(t>>a&1)p[a]|=1<<x;assert(x==11);
 array<int,16> key;copy(counts,counts+16,key.begin());array<int,4> v{0,1,2,3};do{if(mode==2 && !((v[0]/2==v[1]/2)&&(v[2]/2==v[3]/2)))continue;if(mode==1 && v[0]!=0)continue;array<int,16>q{};for(int t=0;t<16;t++){int m=0;for(int j=0;j<4;j++)if(t>>j&1)m|=1<<v[j];q[m]=counts[t];}if(q<key)return;}while(next_permutation(v.begin(),v.end()));types.push_back(p);return;}
 int m=n;for(int j=0;j<4;j++)if(i>>j&1)m=min(m,d[j]);for(int k=0;k<=m;k++){auto e=d;for(int j=0;j<4;j++)if(i>>j&1)e[j]-=k;bool ok=true;for(int j=0;j<4;j++)if(e[j]>n-k)ok=false;if(ok){counts[i]=k;gen(i+1,n-k,e);}}}
struct Instance{array<int,4> p{};Row a{},b{};Multi knownA{},knownB{};bool known=true;};
vector<Instance> instances;
void addinstance(vector<pair<int,int>> u,vector<pair<int,int>> v,array<int,4> p={}){
 Instance z;z.p=p;array<int,K> a{},b{};for(int i=0;i<M;i++){int m=D.blocks[i],ea=0,eb=0;for(auto [P,w]:u){ea+=w*(!(m&P));eb+=w*(m==P);}for(auto [Q,w]:v){ea+=w*(m==Q);eb+=w*(!(m&Q));}if(ea<0||eb<0)z.known=false;z.knownA[i]=max(0,ea);z.knownB[i]=max(0,eb);for(int t:D.pat[i])a[t]+=ea,b[t]+=eb;}
 for(int t=0;t<K;t++){if(a[t]<0||b[t]<0)return;z.a[t]=a[t];z.b[t]=b[t];}instances.push_back(z);
}
void exceptional(){
 for(vector<int> sizes: {vector<int>{1,1,1,1},vector<int>{2,1,1,1},vector<int>{1,1,1,1,1}}){int r=accumulate(sizes.begin(),sizes.end(),0),j=0;vector<int> flips;int base=0;for(int k:sizes){int mask=0;for(int i=0;i<k;i++){mask|=1<<j;base|=1<<j;j++;}for(int i=0;i<k;i++){mask|=1<<j;j++;}flips.push_back(mask);}for(int i=r;i<5;i++)base|=1<<j++;assert(j<=11&&__builtin_popcount((unsigned)base)==5);vector<pair<int,int>> v;for(int mask:flips){int q=base^mask;assert(__builtin_popcount((unsigned)q)==5);v.push_back({q,1});}v.push_back({base,3-(int)sizes.size()});for(int P:D.blocks)addinstance({{P,1}},v,{P,base,(int)sizes.size(),r});}
}
void local_checks(){
 for(int x=0;x<=2;x++){int y=4-x,U=6*x+y,W=x+6*y,bad=0;for(int a=0;a<=x;a++)for(int b=0;b<=y;b++)for(int c=0;c<=x;c++)for(int d=0;d<=y;d++){
 int ui=5*(x-a)+b,uj=5*(x-c)+d,vi=5*(y-b)+a,vj=5*(y-d)+c;
 for(int u=max(0,ui+uj-U);u<=min(ui,uj);u++)for(int v=max(0,vi+vj-W);v<=min(vi,vj);v++){
 int p=u-4*(x-a-c),q=v-4*(y-b-d),P=4*p-q,Q=4*q-p;if(P%15||Q%15)continue;P/=15;Q/=15;
 if(P<max(0,a+c-x)||P>min(a,c)||Q<max(0,b+d-y)||Q>min(b,d)){bad++;assert(x==1&&a==0&&b==0&&c==0&&d==0&&P==-1&&Q==1);}}}assert(bad==(x==1?1:0));}
 auto deg=[](int t,int a){return t==1?9-a:5+a;};auto pair=[](int t,int a,int s,int b,int c){if(t==1&&s==1)return 4*c+2+(1-a)*(1-b);if(t==2&&s==2)return 4*c+a*b;if(t==2){swap(t,s);swap(a,b);}return 4*c+1+(1-a)*b;};
 for(int t=1;t<=2;t++)for(int s=1;s<=2;s++)for(int r=1;r<=2;r++)for(int a=0;a<2;a++)for(int b=0;b<2;b++)for(int c=0;c<2;c++)assert(pair(t,a,s,b,1)+pair(s,b,r,c,1)-pair(t,a,r,c,0)>deg(s,b));
 for(int z=0;z<4;z++){Multi a{},b{},ea{},eb{};for(int i=0;i<M;i++)a[i]=((i*37+z*13)%101)<(z+1)*3;for(int i=0;i<M;i++){b[i]=1;for(int j=0;j<M;j++)if(a[j]&&!(D.blocks[i]&D.blocks[j]))b[i]=0;}for(int i=0;i<M;i++){a[i]=1;for(int j=0;j<M;j++)if(b[j]&&!(D.blocks[i]&D.blocks[j]))a[i]=0;}for(int i=0;i<M;i++){int u=b[i]-1,v=a[i]-1;for(int j=0;j<M;j++)if(!(D.blocks[i]&D.blocks[j]))u+=a[j],v+=b[j];assert(u>=0&&v>=0);ea[i]=u;eb[i]=v;}assert(compatible(ea,eb,accumulate(a.begin(),a.end(),0)-66,accumulate(b.begin(),b.end(),0)-66));}
 fprintf(stderr,"PASS local pair positivity, rare-label transitivity, and four actual closed-pair controls\n");
}
int main(int argc,char**argv){local_checks();mode=argc>1?atoi(argv[1]):2;gen(0,11,{5,5,5,5});for(auto p:types){if(mode==2)addinstance({{p[0],1},{p[1],1}},{{p[2],1},{p[3],1}},p);else if(mode==1)addinstance({{p[0],1}},{{p[1],1},{p[2],1},{p[3],1}},p);else addinstance({},{{p[0],1},{p[1],1},{p[2],1},{p[3],1}},p);}int ordinary=instances.size();if(mode==1)exceptional();int begin=argc>2?atoi(argv[2]):0,end=argc>3?atoi(argv[3]):instances.size();uint64_t lim=argc>4?strtoull(argv[4],0,10):10000000;int maxsol=argc>5?atoi(argv[5]):100000;fprintf(stderr,"types=%zu ordinary=%d instances=%zu range=%d:%d\n",types.size(),ordinary,instances.size(),begin,end);uint64_t nodes=0,solutions=0,alt=0,pairs=0;int aborted=0,survived=0,done=0,empty=0;auto t=chrono::steady_clock::now();for(int i=begin;i<min(end,(int)instances.size());i++){
 auto z=instances[i];auto p=z.p;Search sa(lim,maxsol),sb(lim,maxsol);if(mode==0){assert(z.known);sa.sols.push_back(z.knownA);}else sa.run(z.a,6*mode+(4-mode));sb.run(z.b,mode+6*(4-mode));nodes+=sa.nodes+sb.nodes;solutions+=sa.sols.size()+sb.sols.size();if(sa.abort||sb.abort){aborted++;printf("ABORT %d %d %d %d %d a=%zu/%llu b=%zu/%llu\n",i,p[0],p[1],p[2],p[3],sa.sols.size(),(unsigned long long)sa.nodes,sb.sols.size(),(unsigned long long)sb.nodes);fflush(stdout);continue;}
 if(z.known){assert(find(sa.sols.begin(),sa.sols.end(),z.knownA)!=sa.sols.end());assert(find(sb.sols.begin(),sb.sols.end(),z.knownB)!=sb.sols.end());}done++;if(sa.sols.empty()||sb.sols.empty())empty++;if(sa.sols.size()>1||sb.sols.size()>1)alt++;for(auto &a:sa.sols)for(auto &b:sb.sols){pairs++;if(compatible(a,b,mode,4-mode)){survived++;printf("SURVIVE %d %d %d %d %d a=%zu b=%zu\n",i,p[0],p[1],p[2],p[3],sa.sols.size(),sb.sols.size());fflush(stdout);}}
 if(i%100==99)fprintf(stderr,"through=%d done=%d aborted=%d alt=%llu nodes=%llu pairs=%llu survived=%d elapsed=%.3f\n",i+1,done,aborted,(unsigned long long)alt,(unsigned long long)nodes,(unsigned long long)pairs,survived,chrono::duration<double>(chrono::steady_clock::now()-t).count());}
 printf("DONE mode=%d range=%d:%d types=%zu ordinary=%d instances=%zu done=%d aborted=%d empty=%d alt=%llu nodes=%llu solutions=%llu pairs=%llu survived=%d time=%.3f\n",mode,begin,end,types.size(),ordinary,instances.size(),done,aborted,empty,(unsigned long long)alt,(unsigned long long)nodes,(unsigned long long)solutions,(unsigned long long)pairs,survived,chrono::duration<double>(chrono::steady_clock::now()-t).count());
}
