// A27: all decorated generalized-theta cores, odd ambient.  Reuses the
// exact six-letter relation engine in odd_relay_theta27.cpp (pinned in proof).
// g++ -O3 -std=c++20 odd_relay_all27.cpp -o check && ./check
#define main theta27_previous_main
#include "odd_relay_theta27.cpp"
#undef main
#include <map>
#include <set>

struct SignedFactor {Factor f;int q,richmask,directedge;};
bool compatible(int l,int r,int s){return ((r^s)&1)==1-l;}
int richmask(const Path&P,int l){int m=0;for(int r=0;r<4;r++)for(int s=0;s<4;s++)if(compatible(l,r,s)&&(P[4*r+s]&6)&&(P[4*r+s]&9))m|=1<<(4*r+s);return m;}
int basesign(int l,int p,const Path&P){for(int q=0;q<2;q++){bool yes=true;for(int r=0;r<4;r++)for(int s=0;s<4;s++)if(compatible(l,r,s)){int b=(q^((r&1)&p))?6:9;if((P[4*r+s]&b)!=b)yes=false;}if(yes)return q;}throw runtime_error("no base sign");}
SignedFactor classify(int l,Factor f,int d){int q=basesign(l,f.p,f.a),rm=richmask(f.a,l);if(!rm){req(!f.p&&!f.w,"skinny metadata");if(!l)for(int r=0;r<4;r++)for(int s=0;s<4;s++)if(r!=s){int m=f.a[4*r+s],base=q?6:9;req(m&&(m&base)==m,"skinny offdiag base subset");}}
else{req(popcount(unsigned(rm))>=3&&(rm&0x0f0f)&&(rm&0xf0f0),"rich in both orientations, >=3 cells");if(!f.p)for(int sign=0;sign<2;sign++){int mask=0;for(int r=0;r<4;r++)for(int s=0;s<4;s++)if(compatible(l,r,s))for(int x=0;x<2;x++)for(int y=0;y<2;y++)if(f.a[4*r+s]>>(2*x+y)&1)mask|=1<<((r-x+(sign?1:-1)*(s-y)+8)%4);req(mask==15,"rich p0 quotient full");}}
return {f,q,rm,d};}
array<vector<SignedFactor>,2> exact,lower;
void classify_all(){int ns[2]={},nr[2]={};for(size_t i=1;i<W.size();i++){auto w=W[i];auto f=classify(w.l,{extract(w.m),w.p,w.w,w.h},0);(f.richmask?nr:ns)[w.l]++;exact[w.l].push_back(f);}exact[0].push_back(classify(0,{direct(),0,0,0},1));for(int l=0;l<2;l++)for(size_t j=0;j<full[l].size();j++)lower[l].push_back(classify(l,full[l][j],!l&&j+1==full[l].size()));req(ns[0]==270&&ns[1]==198&&nr[0]==94204&&nr[1]==94276,"classification counts");cout<<"exact skinny "<<ns[0]<<","<<ns[1]<<" rich "<<nr[0]<<","<<nr[1]<<" PASS"<<endl;}

// Finite algebra sanity check on Z4^2.  Complementary endpoint pairs are
// B0={00,11}, B1={01,10}; full parity cosets have cardinality 8.
array<array<uint16_t,20>,20> bases;
void algebra(){for(int a=0;a<20;a++)for(int b=0;b<20;b++){uint16_t z=1;for(int i=0;i<a;i++)z=sums[z][9];for(int i=0;i<b;i++)z=sums[z][6];bases[a][b]=z;}
for(int q=0;q<2;q++){int b=q?6:9,o=q?9:6;auto line=sums[sums[sums[1][b]][b]][b];req(popcount(line)==4,"line");auto coset=sums[line][o];req(popcount(coset)==8,"parity coset");for(int f=1;f<16;f++)if((f&6)&&(f&9))req(sums[coset][f]==65535,"rich coset saturation");for(int f=1;f<16;f++)for(int g=1;g<16;g++)for(int h=1;h<16;h++)if((f&b)==b&&(g&b)==b&&(h&b)==b&&(f&o)&&(g&o)&&(h&o))req(sums[sums[sums[line][f]][g]][h]==65535,"three rich saturation");}
cout<<"line and coset saturation PASS"<<endl;}
int targetmask(int k,int a,int b,int r,int s){int z=0;for(int f=0;f<=flex(k,a);f++)for(int g=0;g<=flex(k,b);g++)z|=1<<(4*((r-a-2*f+8)%4)+(s-b-2*g+8)%4);return z;}
int countB(const array<int,4>&n,int c){int b=0;for(int g=0;g<4;g++)if((g%2)^(c&(g/2)))b+=n[g];return b;}
bool singleSafe(int l,int k,int a,int b,const array<int,4>&n,const SignedFactor&f){auto m=n;m[2*f.f.p+f.q]--;for(int c=0;c<2;c++){int nb=countB(m,c),na=k-1-nb;for(int r=c;r<4;r+=2)for(int s=c^(1-l);s<4;s+=2)if(sums[bases[na][nb]][f.f.a[4*r+s]]&targetmask(k,a,b,r,s))return true;}return false;}
using Catalog=array<vector<SignedFactor>,4>;
struct Result{uint64_t nodes=0,leaves=0;};
void rec(int l,int k,int a,int b,int wtarget,const Catalog&cat,array<int,4> n,int g,int at,int w,int h,int d,const Agg&A,Result&stat){stat.nodes++;while(g<4&&n[g]==0){g++;at=0;}if(g==4){if(w!=wtarget||!h)return;stat.leaves++;req(safeone(k,a,b,A,true),"small l1 failure");return;}n[g]--;for(int i=at;i<(int)cat[g].size();i++){auto f=cat[g][i];if(d+f.directedge>1)continue;Agg B;if(!join(A,f.f.a,B,l))continue;rec(l,k,a,b,wtarget,cat,n,g,i,w^f.f.w,h|f.f.h,d+f.directedge,B,stat);}}
void small(){for(int l=0;l<2;l++)for(int k=4;k<=5;k++){Result stat;uint64_t profiles=0,live=0,richprofiles=0;auto&fs=l?lower[l]:exact[l];array<int,4>n;for(n[0]=0;n[0]<=k;n[0]++)for(n[1]=0;n[1]<=k-n[0];n[1]++)for(n[2]=0;n[2]<=k-n[0]-n[1];n[2]++){n[3]=k-n[0]-n[1]-n[2];if((n[2]+n[3])%2)continue;for(int a=0;a<4;a++)for(int b=0;b<4;b++){int wtarg=1^wt(k,a)^wt(k,b);profiles++;Catalog cat;bool hasrich=false;for(auto f:fs){int g=2*f.f.p+f.q;if(n[g]&&!singleSafe(l,k,a,b,n,f)){cat[g].push_back(f);hasrich|=f.richmask!=0;}}bool ok=true;for(int g=0;g<4;g++)if(n[g]&&cat[g].empty())ok=false;if(!ok)continue;live++;richprofiles+=hasrich;if(!l)req(!hasrich,"small l0 actual rich failure");else rec(l,k,a,b,wtarg,cat,n,0,0,0,0,0,empty(),stat);}}
cout<<"small l="<<l<<" k="<<k<<" profiles="<<profiles<<" live="<<live<<" richprofiles="<<richprofiles<<" nodes="<<stat.nodes<<" leaves="<<stat.leaves<<" PASS"<<endl;}}

// Exact finite-state induction for skinny l=1 path lists, all lengths/counts.
struct SkinnyState {Agg a;int h;bool operator==(const SkinnyState&)const=default;};
struct SkinnyHash {size_t operator()(const SkinnyState&s)const{return SH{}({s.a,0,0,s.h});}};
void skinny_l1(){vector<SignedFactor>skin;for(auto f:lower[1])if(!f.richmask)skin.push_back(f);req(skin.size()==22,"skinny lower cover");unordered_set<SkinnyState,SkinnyHash>cur,next;array<unordered_set<SkinnyState,SkinnyHash>,8>hist;cur.insert({empty(),0});uint64_t tries=0;for(int k=1;k<=50;k++){next.clear();for(auto s:cur)for(auto f:skin){tries++;Agg a;if(join(s.a,f.f.a,a,1))next.insert({a,s.h|f.f.h});}for(auto s:next)if(k>=3&&s.h)req(!bad(k%8,0,s.a,true),"skinny l1 failure");if(k>=9&&next==hist[k%8]){req(k==21&&next.size()==34412,"skinny l1 period");cout<<"skinny l1 fold "<<k<<"->"<<k-8<<" states="<<next.size()<<" transitions="<<tries<<" PASS"<<endl;return;}hist[k%8]=next;cur.swap(next);}throw runtime_error("no fold");}

// Track original word-state and changed relation, with mandatory change of
// its first bare letter and optional change of one later bare letter.
// A two-mark skinny result preserves sign and frees EVERY forced offdiag bit.
void marked_l0(){vector<bool>target(W.size()),live(W.size());deque<int>q;int nc=0;for(size_t i=1;i<W.size();i++){auto w=W[i];if(w.p||w.w||w.l||richmask(extract(w.m),0))continue;target[i]=live[i]=true;q.push_back(i);nc++;}while(!q.empty()){int i=q.front();q.pop_front();for(int j:pred[i])if(!live[j]){live[j]=true;q.push_back(j);}}
unordered_set<Mark,MH>seen;vector<Mark>v;auto put=[&](Mark x){if(seen.insert(x).second)v.push_back(x);};put({0,Id,0});int n0=0,n1=0,n2=0,n2skin=0;set<pair<Path,Path>>twos;for(size_t i=0;i<v.size();i++){auto s=v[i];if(target[s.i]){auto P=extract(W[s.i].m),Q=extract(s.m);int m=richmask(Q,0),base=basesign(0,0,P)?6:9;if(!s.c){n0++;for(int r=0;r<4;r++)for(int t=0;t<4;t++)if(r!=t)req(P[4*r+t]==base,"relay-only forced bit");}else if(s.c==1){n1++;req(m,"single flip not rich");}else{n2++;if(!m){n2skin++;twos.insert({P,Q});req(basesign(0,0,Q)==basesign(0,0,P),"two-flip sign");for(int r=0;r<4;r++)for(int t=0;t<4;t++)if(r!=t&&P[4*r+t]!=base)req(Q[4*r+t]==base,"two-flip forced bit remains");}}}
for(int j=0;j<6;j++){int k=nx[s.i][j];if(!live[k])continue;bool must=s.c==0&&j<4;if(!must)put({k,literal(s.m,letter(j)),s.c});if(j<4&&s.c<2)put({k,literal(s.m,letter(3-j)),s.c+1});}}
req(nc==270&&v.size()==36105&&twos.size()==370,"marked closure counts");cout<<"marked l0 target="<<nc<<" live="<<count(live.begin(),live.end(),true)<<" states="<<v.size()<<" endpoints 0/1/2="<<n0<<","<<n1<<","<<n2<<" two skinny="<<n2skin<<" distinct="<<twos.size()<<" PASS"<<endl;}
int main(){words();init();classify_all();algebra();small();skinny_l1();marked_l0();cout<<"ALL DECORATED THETA THEOREM PASS"<<endl;}
