#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <unordered_set>
#include <chrono>
using U=uint64_t; using V=uint32_t;
U bit(int x){return U(1)<<x;}
int pc(U x){return __builtin_popcountll(x);}
int first(U x){return __builtin_ctzll(x);}
U sub[64],sup[64],forced; std::vector<int> rows[5]; int idx[64];
struct Perm{std::array<int,64> map; std::array<int,15> p2,p4; std::array<int,20> p3; std::array<V,1024> tlo,thi; std::array<V,256> plo,phi;};
std::vector<Perm> perms;
V permMask(V mask,const int* p){V v=0;while(mask){int i=first(mask);mask&=mask-1;v|=V(1)<<p[i];}return v;}
V trans3(V x,const Perm&p){return p.tlo[x&1023]|p.thi[x>>10];}
V trans2(V x,const Perm&p){return p.plo[x&255]|p.phi[x>>8];}
U rowMask(V x,int n){U r=0;while(x){int i=first(x);x&=x-1;r|=bit(rows[n][i]);}return r;}
V getForced(U F,int n){V t=0;for(U a=F;a;a&=a-1)for(U b=a&(a-1);b;b&=b-1){int s=first(a)&first(b);if(pc(s)==n)t|=V(1)<<idx[s];}return t;}
// all permissible supersets of required mask, in ascending order
struct Solver{
 U F,R=0,goal; int coeff[64]={},rem[64]={},labels[64],seq[2048],nl=0,ns=0,total=0; U masks[64]; std::unordered_set<U> seen; uint64_t visits=0; uint64_t rng;
 Solver(U f):F(f),rng(f^0x9e3779b97f4a7c15ULL){coeff[0]=-1;for(U q=F&~U(1);q;q&=q-1){int s=first(q),c=0;for(U r=(F&sub[s])&~bit(s);r;r&=r-1)c-=coeff[first(r)];coeff[s]=c;if(!c)R|=F&sub[s];}R&=~U(1);goal=R;for(U q=R;q;q&=q-1){int s=first(q);if(coeff[s]){labels[nl++]=s;masks[s]=sup[s]&R;rem[s]=std::abs(coeff[s]);total+=rem[s];}}assert(total<2048);std::sort(labels,labels+nl,[&](int a,int b){if((coeff[a]<0)!=(coeff[b]<0))return coeff[a]<0;int x=pc(masks[a]),y=pc(masks[b]);return x==y?a<b:(coeff[a]<0?x>y:x<y);});}
 bool legal(U A,int s){return coeff[s]>0 ? !(A&masks[s]) : (A&masks[s])==masks[s];}
 bool greedy(){U A=0;for(int d=0;d<total;d++){int t=-1;for(int i=0;i<nl;i++){int s=labels[i];if(rem[s]&&legal(A,s)){t=s;break;}}if(t<0){while(ns)rem[seq[--ns]]++;return false;}--rem[t];A^=masks[t];seq[ns++]=t;}assert(A==goal);return true;}
 U random(){rng^=rng<<13;rng^=rng>>7;rng^=rng<<17;return rng;}
 bool randomized(int tries=16){for(int z=0;z<tries;z++){U A=0;int ord[64];for(int j=0;j<nl;j++)ord[j]=labels[j];for(int j=nl-1;j>0;j--)std::swap(ord[j],ord[random()%(j+1)]);while(ns<total){int t=-1;for(int j=0;j<nl;j++){int s=ord[j];if(rem[s]&&legal(A,s)){if(t<0)t=s;if(coeff[s]<0){t=s;break;}}}if(t<0)break;--rem[t];A^=masks[t];seq[ns++]=t;}if(ns==total){assert(A==goal);return true;}while(ns)rem[seq[--ns]]++;}return false;}
 bool dfs(U A,int d){++visits;if(d==total){assert(A==goal);return true;}if(!seen.insert(A).second)return false;for(int i=0;i<nl;i++){int s=labels[i];if(rem[s]&&legal(A,s)){--rem[s];seq[ns++]=s;if(dfs(A^masks[s],d+1))return true;--ns;++rem[s];}}return false;}
 bool replay(){U A=0;int ct[64]={};for(int i=0;i<ns;i++){int s=seq[i];assert(coeff[s]&&legal(A,s));A^=masks[s];ct[s]++;}for(int i=0;i<nl;i++){int s=labels[i];assert(ct[s]==std::abs(coeff[s]));}return A==goal;}
 bool bfs(){std::vector<U> queue{0};seen.clear();seen.insert(0);for(size_t i=0;i<queue.size();i++){U A=queue[i];if(A==goal)return true;for(int j=0;j<nl;j++){int s=labels[j];U hit=A&masks[s];if(hit&&hit!=masks[s])continue;U B=A^masks[s];if(seen.insert(B).second)queue.push_back(B);}}return false;}
};
// Exact maximal-coordinate quotient when c(U)=0. Nonmax moves may be restricted
// to their prescribed signed multiplicities as a sufficient winning search;
// all maximal-buffer toggles are unrestricted and explicitly replayed.
struct BufferSolver{
 U F,B=0,Vr,goal,mask[64],fullmask[64];int m,nl=0,labels[64],rem[64]={},coeff[64],weight[64],d[64],seq[2048],ns=0,total=0;uint64_t visits=0,rng;std::unordered_set<U> seen;
 BufferSolver(U f,const Solver& sol):F(f),rng(f^0x243f6a8885a308d3ULL){assert(sol.coeff[63]==0);U proper=F&~(bit(0)|bit(63));for(U q=proper;q;q&=q-1){int s=first(q);if(sol.coeff[s]&&!(sup[s]&proper&~bit(s)))B|=bit(s);}m=pc(B);Vr=proper&~B;goal=Vr;for(U q=Vr;q;q&=q-1){int s=first(q);coeff[s]=sol.coeff[s];if(coeff[s]){labels[nl++]=s;mask[s]=sup[s]&Vr;fullmask[s]=sup[s]&F;d[s]=pc(sup[s]&B);weight[s]=1-d[s];rem[s]=std::abs(coeff[s]);total+=rem[s];}}assert(total<2048);std::sort(labels,labels+nl,[&](int a,int b){if((coeff[a]<0)!=(coeff[b]<0))return coeff[a]<0;int x=pc(mask[a]),y=pc(mask[b]);return x==y?a<b:(coeff[a]<0?x>y:x<y);});}
 bool legal(U A,int H,int s){int t=coeff[s]>0?-H:1-H;if(t<0||t>m)return false;return coeff[s]>0 ? !(A&mask[s])&&t+d[s]<=m : (A&mask[s])==mask[s]&&t>=d[s];}
 bool dfs(U A,int H){++visits;if(ns==total){assert(A==goal&&H==1-m);return true;}if(!seen.insert(A).second)return false;for(int j=0;j<nl;j++){int s=labels[j];if(rem[s]&&legal(A,H,s)){--rem[s];seq[ns++]=s;if(dfs(A^mask[s],H+(coeff[s]>0?weight[s]:-weight[s])))return true;--ns;++rem[s];}}return false;}
 bool greedy(){U A=0;int H=0;while(ns<total){int s=-1;for(int j=0;j<nl;j++){int a=labels[j];if(rem[a]&&legal(A,H,a)){s=a;break;}}if(s<0){while(ns)rem[seq[--ns]]++;return false;}--rem[s];seq[ns++]=s;A^=mask[s];H+=coeff[s]>0?weight[s]:-weight[s];}assert(A==goal&&H==1-m);return true;}
 U random(){rng^=rng<<13;rng^=rng>>7;rng^=rng<<17;return rng;}
 bool randomized(int tries){for(int z=0;z<tries;z++){U A=0;int H=0;while(ns<total){int neg[64],pos[64],nn=0,np=0;for(int j=0;j<nl;j++){int s=labels[j];if(rem[s]&&legal(A,H,s)){if(coeff[s]<0)neg[nn++]=s;else pos[np++]=s;}}if(!nn&&!np)break;int s=nn?neg[random()%nn]:pos[random()%np];--rem[s];seq[ns++]=s;A^=mask[s];H+=coeff[s]>0?weight[s]:-weight[s];}if(ns==total){assert(A==goal&&H==1-m);return true;}while(ns)rem[seq[--ns]]++;}return false;}
 bool replay(){U A=0;int ct[64]={};auto toggle=[&](int s,bool pos){U col=sup[s]&F;assert(pos?!(A&col):(A&col)==col);A^=col;};for(int i=0;i<ns;i++){int s=seq[i];assert(coeff[s]);bool pos=coeff[s]>0;int desired=pos?0:1;bool u=(A&bit(63))!=0;if(u!=desired){U opts=desired?(B&~A):(B&A);assert(opts);toggle(first(opts),desired);}
  U needed=B&sup[s];if(pos){while(A&needed){U x=A&needed,y=B&~needed&~A;assert(y);toggle(first(y),true);toggle(first(x),false);}}
  else{while(needed&~A){U x=needed&~A,y=B&~needed&A;assert(y);toggle(first(y),false);toggle(first(x),true);}}
  toggle(s,pos);ct[s]++;}
  for(int j=0;j<nl;j++){int s=labels[j];assert(ct[s]==std::abs(coeff[s]));}if(!(A&bit(63))){U opts=B&~A;assert(opts);toggle(first(opts),true);}return A==(F&~bit(0));}
};
uint64_t counts[10],byorder[65][10],n4=0,n3=0,raw2=0,n2=0,visits=0,maxvisits=0;
// Type 4: proper maximal nonzero under nonzero full (strict residual compression).
// Type 5: nonzero twin minimum. Type 6: proper closed module.
// Type 7: maximal bag with principal nonempty overlap (or arbitrary principal overlap
// with nonzero full). These are induction reductions, not schedule certificates.
int prune(U F,const Solver& sol){
 U proper=F&~(bit(0)|bit(63));U maxs=0;
 for(U q=proper;q;q&=q-1){int s=first(q);if(!(sup[s]&proper&~bit(s)))maxs|=bit(s);}
 if(sol.coeff[63])for(U q=maxs;q;q&=q-1)if(sol.coeff[first(q)])return 4;
 for(int i=0;i<6;i++)for(int j=i+1;j<6;j++){
   bool twin=true;int K=63;for(U q=F&~(forced&~bit(63));q;q&=q-1){int s=first(q);bool a=s&(1<<i),b=s&(1<<j);if(a!=b){twin=false;break;}if(a)K&=s;}
   if(twin&&sol.coeff[K])return 5;
 }
 for(U q=proper&~forced;q;q&=q-1){int A=first(q);bool module=true;for(U r=proper;r;r&=r-1){int T=first(r),v=A&T;if(v&&v!=A&&v!=T){module=false;break;}}if(module)return 6;}
 for(U q=maxs;q;q&=q-1){int B=first(q),I=0;for(U r=maxs&~bit(B);r;r&=r-1)I|=B&first(r);if((I||sol.coeff[63])){for(U r=maxs&~bit(B);r;r&=r-1)if((B&first(r))==I)return 7;}}
 // Proper-only atom deletion, including balanced zero full coefficient.
 for(int i=0;i<6;i++){
  int b=1<<i;bool ok=true;int g=1;
  for(U q=proper;q;q&=q-1){int s=first(q);if(s&b){if(!(F&bit(s^b))){ok=false;break;}}else g-=sol.coeff[s];}
  if(ok&&(sol.coeff[63]||!g))return 8;
 }
 return -1;
}
bool useBuffer=false; uint64_t bufvis=0,bufmax=0;
void check(U F){int n=pc(F);Solver sol(F);int type;if(!sol.R)type=0;else if((type=prune(F,sol))>=0){}else if(sol.greedy()||sol.randomized()){assert(sol.replay());type=1;}else if(useBuffer&&sol.coeff[63]==0&&[&](){BufferSolver b(F,sol);if(!b.m)return false;bool ok=false;if(F==9394358599771226111ULL){const int word[]={1,9,41,33,8,12,44,40,32,48,3,52,50,36,7,14,13,5,11,10,49,42,4,20,22,6,35,26,19,21,17,28,25,24,38,34,16,18,2};assert(sizeof(word)/sizeof(word[0])==size_t(b.total));for(int s:word)b.seq[b.ns++]=s;ok=true;}else if(F==9466416331248107519ULL){const int word[]={4,6,14,12,44,7,13,5,1,9,11,3,2,10,36,38,8,24,34,28,56,35,26,25,17,52,50,19,18,42,40,41,37,49,33,22,21,20,32,48,16};assert(sizeof(word)/sizeof(word[0])==size_t(b.total));for(int s:word)b.seq[b.ns++]=s;ok=true;}else ok=b.greedy()||b.randomized(pc(F)>=40?4096:32)||b.dfs(0,0);bufvis+=b.visits;bufmax=std::max(bufmax,b.visits);if(ok)assert(b.replay());return ok;}()){type=9;}else if(sol.dfs(0,0)){assert(sol.replay());type=2;}else if(sol.bfs())type=3;else{std::cerr<<"LOSER "<<F<<" n="<<n<<" residual="<<pc(sol.R)<<"\n";std::exit(2);}counts[type]++;byorder[n][type]++;visits+=sol.visits;maxvisits=std::max(maxvisits,sol.visits);}
int main(int argc,char**argv){for(int s=0;s<64;s++){int n=pc(s);if(2<=n&&n<=4){idx[s]=rows[n].size();rows[n].push_back(s);}for(int t=0;t<64;t++){if((s&t)==t)sub[s]|=bit(t);if((s&t)==s)sup[s]|=bit(t);}}forced=bit(0)|bit(63);for(int i=0;i<6;i++)forced|=bit(1<<i);std::array<int,6> p{0,1,2,3,4,5};do{Perm q{};for(int s=0;s<64;s++){int v=0;for(int i=0;i<6;i++)if(s&(1<<i))v|=1<<p[i];q.map[s]=v;}for(int i=0;i<15;i++){q.p2[i]=idx[q.map[rows[2][i]]];q.p4[i]=idx[q.map[rows[4][i]]];}for(int i=0;i<20;i++)q.p3[i]=idx[q.map[rows[3][i]]];for(int i=0;i<1024;i++){q.tlo[i]=permMask(i,q.p3.data());q.thi[i]=permMask(i<<10,q.p3.data());}for(int i=0;i<256;i++){q.plo[i]=permMask(i,q.p2.data());if(i<128)q.phi[i]=permMask(i<<8,q.p2.data());}perms.push_back(q);}while(std::next_permutation(p.begin(),p.end()));assert(perms.size()==720);
 int start=argc>1?atoi(argv[1]):0, end=argc>2?atoi(argv[2]):156;int shard=argc>3?atoi(argv[3]):0, nshards=argc>4?atoi(argv[4]):1;bool countOnly=argc>5&&std::string(argv[5])=="count";useBuffer=argc>5&&std::string(argv[5])=="buffer";assert(nshards>0&&shard>=0&&shard<nshards);std::vector<bool> seen4(1<<15),seen3(1<<20),seen2(1<<15);int ordinal=0;for(V a=0;a<(1<<15);a++){if(seen4[a])continue;std::vector<int> stab4;for(int j=0;j<720;j++){V b=permMask(a,perms[j].p4.data());seen4[b]=true;if(b==a)stab4.push_back(j);}int id=ordinal++;if(id<start||id>=end)continue;n4++;U A=rowMask(a,4);V req3=getForced(A,3),avail3=((1<<20)-1)^req3;std::fill(seen3.begin(),seen3.end(),false);uint64_t tordinal=0;for(V t=0;;t=(t-avail3)&avail3){V b=t|req3;if(!seen3[b]){std::vector<int> stab3;for(int j:stab4){V z=trans3(b,perms[j]);seen3[z]=true;if(z==b)stab3.push_back(j);}if(tordinal++%nshards==shard){n3++;U B=A|rowMask(b,3);V req2=getForced(B,2),avail2=((1<<15)-1)^req2;raw2+=U(1)<<pc(avail2);if(!countOnly){ // enumerate pair masks; quotient by joint stabilizer only when worth the marking cost
  if(stab3.size()==1){for(V s=0;;s=(s-avail2)&avail2){n2++;check(forced|B|rowMask(s|req2,2));if(s==avail2)break;}}
  else{std::fill(seen2.begin(),seen2.end(),false);for(V s=0;;s=(s-avail2)&avail2){V d=s|req2;if(!seen2[d]){n2++;for(int j:stab3)seen2[trans2(d,perms[j])]=true;check(forced|B|rowMask(d,2));}if(s==avail2)break;}}
 }}}if(t==avail3)break;}std::cout<<"4orbit "<<id<<" rows "<<pc(a)<<" n3 "<<n3<<" raw2 "<<raw2<<" n2 "<<n2<<" counts "<<counts[0]<<" "<<counts[1]<<" "<<counts[2]<<" "<<counts[3]<<" pruned "<<counts[4]<<" "<<counts[5]<<" "<<counts[6]<<" "<<counts[7]<<" "<<counts[8]<<" buffer "<<counts[9]<<" visits "<<visits<<" max "<<maxvisits<<std::endl;}
 assert(ordinal==156);for(int n=0;n<65;n++)if(byorder[n][0]+byorder[n][1]+byorder[n][2]+byorder[n][3]+byorder[n][4]+byorder[n][5]+byorder[n][6]+byorder[n][7]+byorder[n][8]+byorder[n][9])std::cout<<"order "<<n<<" "<<byorder[n][0]<<" "<<byorder[n][1]<<" "<<byorder[n][2]<<" "<<byorder[n][3]<<" "<<byorder[n][4]<<" "<<byorder[n][5]<<" "<<byorder[n][6]<<" "<<byorder[n][7]<<" "<<byorder[n][8]<<" "<<byorder[n][9]<<"\n";std::cout<<"TOTAL "<<n4<<" "<<n3<<" "<<raw2<<" "<<n2<<" "<<counts[0]<<" "<<counts[1]<<" "<<counts[2]<<" "<<counts[3]<<" "<<counts[4]<<" "<<counts[5]<<" "<<counts[6]<<" "<<counts[7]<<" "<<counts[8]<<" "<<counts[9]<<" "<<visits<<" "<<maxvisits<<" "<<bufvis<<" "<<bufmax<<"\n";}
