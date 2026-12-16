#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <vector>
using namespace std;
using Mask=uint32_t;
inline int pc(Mask x){return __builtin_popcount(x);}
inline int ctz(Mask x){return __builtin_ctz(x);}
struct Group {int start,len,deg; Mask pref;};
struct Search {
 int p,q,m,t,D,CD; uint64_t nodes=0,rowsprune=0,partialcolprune=0,leaves=0,colprune=0,conn=0,mixedprune=0,bad=0,mergeprune=0,canonicalprune=0,twinprune=0,matchprune=0,leafprune=0,connectprune=0,leafcapacityprune=0;
 array<Mask,28> rows{},cols{}; array<int,28> cd{};
 array<vector<Mask>,28> packs;
 array<array<Mask,28>,28> pgroups{}; array<int,28> pgn{};
 array<Mask,28> disj{};
 array<array<Mask,28>,28> components{}; array<int,28> component_count{};
 array<Mask,28> leaf_columns{};
 // A union mask appears once for each disjoint choice of processed rows; duplicates are harmless.
 bool extend_pack(const vector<Mask>& old,Mask r,vector<Mask>& nw) {
   nw.clear(); int s=pc(r);
   for(Mask u:old) if(!(u&r) && pc(u)+s>=t) return false;
   nw.insert(nw.end(),old.begin(),old.end());
   for(Mask u:old) if(!(u&r)) nw.push_back(u|r);
   return true;
 }
 // Test whether a subset can save at least s singleton row terms by grouping disjoint neighborhoods.
 bool groups_rec(Mask U,const Mask* adj,int s){
   if(s<=0)return true;
   if(pc(U)<=s)return false;
   int v=-1,md=0;
   for(Mask V=U;V;V&=V-1){int k=ctz(V),d=pc(U&adj[k]);if(d>md){md=d;v=k;}}
   if(v<0)return false;
   U^=1u<<v;
   if(group_extend(U,U&adj[v],adj,s,0))return true;
   return groups_rec(U,adj,s);
 }
 bool group_extend(Mask U,Mask candidates,const Mask* adj,int s,int saved){
   if(saved>=s)return true;
   if(saved && groups_rec(U,adj,s-saved))return true;
   while(candidates){int k=ctz(candidates);candidates&=candidates-1;
     if(group_extend(U^(1u<<k),candidates&adj[k],adj,s,saved+1))return true;}
   return false;
 }
 bool merge_rows(int i,Mask rm){
   int s=p-6;
   if(extra()&&i+1==p){rows[i]=rm;return line_color(rows.data(),p);}
   Mask ds=0;for(int j=0;j<i;j++)if(!(rows[j]&rm))ds|=1u<<j;
   if(!ds)return false;
   if(s==1)return true;
   if(i+1<=s)return false;
   if(s==2){ // new vertex is needed, since previous prefix did not prune
     for(Mask V=ds;V;V&=V-1){int j=ctz(V);if(disj[j]&ds)return true;
       for(int k=0;k<i;k++)if(k!=j&&(disj[k]&~(1u<<j)&((1u<<i)-1)))return true;}
     return false;
   }
   if(i+1<p && s>3)return false; // only an optional sufficient pruning test
   array<Mask,28> da=disj;da[i]=ds;for(Mask V=ds;V;V&=V-1)da[ctz(V)]|=1u<<i;
   return groups_rec((1u<<(i+1))-1,da.data(),s);
 }
 bool merge_cols(){
   if(extra())return line_color(cols.data(),q);
   int s=q-6;array<Mask,28> adj{};
   for(int a=0;a<q;a++)for(int b=0;b<a;b++)if(!(cols[a]&cols[b])){adj[a]|=1u<<b;adj[b]|=1u<<a;}
   return groups_rec((1u<<q)-1,adj.data(),s);
 }
 bool augment(int i,Mask &seen,array<int,28>& mate){
   for(Mask V=rows[i]&~seen;V;V&=V-1){int j=ctz(V);if(seen>>j&1)continue;seen|=1u<<j;if(mate[j]<0||augment(mate[j],seen,mate)){mate[j]=i;return true;}}
   return false;
 }
 bool matching7(){array<int,28> mate;mate.fill(-1);int k=0;for(int i=0;i<p;i++){Mask seen=0;if(augment(i,seen,mate)&&++k>=7)return true;}return false;}
 // New m=27 leaf packing/center-degree lemmas; prerequisites k_6>=26 and k_5=20.
 // Center degree >=4 is safe by the rank-three star/triangle classification
 // of the avoiding row block if the deleting packing does not already exist.
 // A processed leaf's column degree can only increase, so current degrees
 // give a sound lower bound for the final pattern. Column leaves are tested
 // only at a complete pattern, when their degrees cannot increase.
 bool leaf_extension(int upto){
   if(m!=27)return false;
   for(int v=0;v<upto;v++)if(pc(rows[v])==1){
     int j=ctz(rows[v]),d=cd[j];
     if(d>=4)return true;
     for(Mask u:packs[upto])if(!(u&(1u<<j))&&d+pc(u)>=t)return true;
   }
   if(upto==p)for(int v=0;v<q;v++)if(cd[v]==1){
     int i=ctz(cols[v]),d=pc(rows[i]);
     if(d>=4)return true;
     if(mixed_col(((1u<<q)-1)&~rows[i],0,d))return true;
   }
   return false;
 }
 // No surviving final pattern can have a column leaf at a row of degree >=4.
 // Thus every column incident with a processed high-degree row needs final
 // degree at least two; all other columns still need degree at least one.
 bool leaf_required(int upto,int left){
   if(m!=27)return false;
   Mask high=0;for(int i=0;i<upto;i++)if(pc(rows[i])>=4)high|=rows[i];
   int need=0,rem=p-upto;
   for(int j=0;j<q;j++){
     int missing=max(0,1+int((high>>j)&1)-cd[j]);
     if(missing>rem)return true;
     need+=missing;
   }
   return need>left;
 }
 // Components of the column co-incidence graph, including unused columns.
 // Each future row of degree d can merge at most d-1 components.
 bool disconnected_prefix(int upto,int left){
   int rem=p-upto,n=component_count[upto];
   if(n<=1)return false;
   if(left-rem<n-1)return true;
   for(int k=0;k<n;k++){
     bool capacity=false;
     for(Mask v=components[upto][k];v;v&=v-1)if(cd[ctz(v)]<CD){capacity=true;break;}
     if(!capacity)return true;
   }
   return false;
 }
 // At least 2*rem-left future rows must be leaves. Duplicate-leaf
 // compression makes their centers distinct. The established leaf lemma
 // excludes a center already of degree>=3 or one with a large avoiding pack.
 bool leaf_capacity(int upto,int left){
   if(m!=27)return false;
   int forced=2*(p-upto)-left;
   if(forced<=0)return false;
   Mask eligible=0,positive=0,twice=0;
   for(int j=0;j<q;j++){
     if(cd[j]>=1)positive|=1u<<j;
     if(cd[j]>=2)twice|=1u<<j;
     if(cd[j]<=2&&!(leaf_columns[upto]&(1u<<j)))eligible|=1u<<j;
   }
   if(pc(eligible)<forced)return true;
   for(Mask u:packs[upto]){
     int w=pc(u);
     if(w>=6)eligible&=u;
     else if(w==5)eligible&=u|~positive;
     else if(w==4)eligible&=u|~twice;
     if(pc(eligible)<forced)return true;
   }
   return false;
 }
 bool prefix_canonical(int i,Mask rm,int deg){
   for(int j=i-1;j>=0 && pc(rows[j])==deg;j--){
     Mask c=0;
     for(int k=0;k<pgn[j];k++){
       Mask g=pgroups[j][k];int d=pc(g&rm);if(d)c|=((1u<<d)-1)<<ctz(g);
     }
     if(c<rows[j])return false;
   }
   return true;
 }
 bool color_rec(const Mask* adj,Mask U,int used,array<int,28>& forb) {
   if(!U)return true;
   int best=-1,bs=-1,bd=-1;
   for(Mask V=U;V;V&=V-1){int i=ctz(V);int s=pc(forb[i]),d=pc(adj[i]&U);if(s>bs||(s==bs&&d>bd)){best=i;bs=s;bd=d;}}
   if(bs>=6)return false;
   U^=1u<<best;
   Mask al=((1u<<min(used+1,6))-1)&~Mask(forb[best]);
   while(al){Mask b=al&-al;al-=b;Mask changed=0;
     for(Mask V=adj[best]&U;V;V&=V-1){int i=ctz(V);if(!(forb[i]&b)){forb[i]|=b;changed|=1u<<i;}}
     if(color_rec(adj,U,max(used,ctz(b)+1),forb))return true;
     for(Mask V=changed;V;V&=V-1)forb[ctz(V)]^=b;
   } return false;
 }
 // The critical-cycle and line-coloring arguments do not require p>=9;
 // enable them also for p=8. Prior completed p=7 remains a separate dependency.
 bool extra() const {return m==27&&p>=8;}
 bool line_color(const Mask* neighborhoods,int n){
   array<Mask,28> adj{};for(int a=0;a<n;a++)for(int b=0;b<a;b++)if(neighborhoods[a]&neighborhoods[b]){adj[a]|=1u<<b;adj[b]|=1u<<a;}
   array<int,28> forb{};return color_rec(adj.data(),(1u<<n)-1,0,forb);
 }
 bool extra_prefix(int i,int left,int cap){
   if(!extra())return false;
   int rem=p-i;
   int high=0;for(int j=0;j<i;j++)high+=pc(rows[j])>=2;
   if(high+min(rem,left-rem)<=6)return true;
   int futurecap=rem?min(cap,left-rem+1):0;
   if(futurecap*(CD-1)<=5 && line_color(rows.data(),i))return true;
   // If the potential column-intersection 6-core has <=6 vertices, every completion is 6-colorable on columns.
   if(rem<=4 || q>=12){
     array<Mask,28> adj{};for(int j=0;j<i;j++)for(Mask v=rows[j];v;v&=v-1){int k=ctz(v);adj[k]|=rows[j]^(1u<<k);}
     array<int,28> extra_deg{};for(int j=0;j<q;j++)extra_deg[j]=min(CD-cd[j],rem)*max(0,futurecap-1);
     Mask U=(1u<<q)-1;bool change=true;while(change&&pc(U)>6){change=false;for(Mask v=U;v;v&=v-1){int j=ctz(v);if(pc(adj[j]&U)+extra_deg[j]<=5){U^=1u<<j;change=true;}}}
     if(pc(U)<=6)return true;
   }
   return false;
 }
 // Detect compatible centers on both sides. Within each side the packing has already been checked.
 // Choose a nonempty disjoint row packing, then enumerate compatible disjoint column stars.
 bool mixed_col(Mask U,Mask used,int wt){
   if(wt>=t)return true;
   int sum=wt; for(Mask V=U;V;V&=V-1)sum+=cd[ctz(V)];if(sum<t)return false;
   while(U){int j=ctz(U);U&=U-1; if(!(used&cols[j])&&mixed_col(U,used|cols[j],wt+cd[j]))return true;}
   return false;
 }
 bool mixed_row(int i,Mask used,Mask allowed,int wt){
   if(!allowed)return false;
   if(wt && mixed_col(allowed,0,wt))return true;
   for(;i<p;i++)if(!(used&rows[i])){
     // Column centers compatible with row i are outside the union of neighbors of every row sharing a column with i.
     Mask ban=0;for(int k=0;k<p;k++)if(rows[k]&rows[i])ban|=rows[k];
     if(mixed_row(i+1,used|rows[i],allowed&~ban,wt+pc(rows[i])))return true;
   }
   return false;
 }
 // Prefix pair conditions: disjoint current column stars of total degree >= t must intersect later.
 // A saturated column cannot gain such an intersection. The pending pairs need at least one future row each.
 bool partialcol(int remrows,int left,int cap){
   if(remrows==0)return true;
   if(remrows>4)return true; // optional safe pruning, no assumption for omitted checks
   int pending=0; array<int,28> count{};
   for(int a=0;a<q;a++)if(cd[a])for(int b=a+1;b<q;b++)if(cd[b]&&cd[a]+cd[b]>=t&&!(cols[a]&cols[b])){
     if(cd[a]==CD||cd[b]==CD)return false;
     pending++;count[a]++;count[b]++;
   }
   if(pending>left*(cap-1)/2)return false;
   for(int j=0;j<q;j++)if(count[j]>min(CD-cd[j],remrows)*(cap-1))return false;
   if(remrows==1){int forced=0;for(int j=0;j<q;j++)if(count[j]||!cd[j])forced++;if(forced>left)return false;}
   return true;
 }
 void finish(){
   leaves++;
   // With unequal side sizes, ties are generated in the smaller-row orientation only.
   if(p>q){for(int j=0;j<q;j++)assert(cd[j]<D);}
   Mask leafcols=0;
   for(int j=0;j<q;j++)if(cd[j]==1){if(leafcols&cols[j]){twinprune++;return;}leafcols|=cols[j];}
   if(!matching7()){matchprune++;return;}
   if(merge_cols()){mergeprune++;return;}
   vector<Mask> pack{0},tmp;
   // Descending degree first makes large disjoint-pair rejection cheap.
   array<int,28> order{};for(int j=0;j<q;j++)order[j]=j;
   sort(order.begin(),order.begin()+q,[&](int a,int b){return cd[a]>cd[b];});
   for(int k=0;k<q;k++){auto c=cols[order[k]];assert(c); if(!extend_pack(pack,c,tmp)){colprune++;return;} pack.swap(tmp);}
   Mask seenr=1,seenc=0;while(true){Mask nr=seenr,nc=seenc;for(Mask v=seenr;v;v&=v-1)nc|=rows[ctz(v)];for(Mask v=nc;v;v&=v-1)nr|=cols[ctz(v)];if(nr==seenr&&nc==seenc)break;seenr=nr;seenc=nc;}
   if(pc(seenr)!=p||pc(seenc)!=q)return;
   conn++;
   if(mixed_row(0,0,(1u<<q)-1,0)){mixedprune++;return;}
   array<int,28> er{},ec{};int n=0;
   // rows use reversed prefix bit indexing; cols use same bit index as rows.
   for(int i=0;i<p;i++)for(Mask v=rows[i];v;v&=v-1){er[n]=i;ec[n]=ctz(v);n++;}
   assert(n==m);array<Mask,28>adj{};
   for(int a=0;a<m;a++)for(int b=0;b<a;b++){
     int i=er[a],j=ec[a],k=er[b],l=ec[b];
     if(i!=k&&j!=l&&((rows[i]>>l&1)||(rows[k]>>j&1))){adj[a]|=1u<<b;adj[b]|=1u<<a;}
   }
   array<int,28> forb{};
   if(!color_rec(adj.data(),(1u<<m)-1,0,forb)){
     bad++; printf("BAD %d %d %d",p,q,m);for(int i=0;i<p;i++)printf(" %u",rows[i]);puts("");fflush(stdout);
   }
 }
 void rec(int i,int left,int cap,const Group* gs,int ngs){
   nodes++; if(i==p){if(left==0){if(leaf_extension(i)){leafprune++;return;}finish();}return;}
   if(i&&pc(rows[i-1])==1&&leaf_extension(i)){leafprune++;return;}
   if(leaf_required(i,left)){leafprune++;return;}
   if(disconnected_prefix(i,left)){connectprune++;return;}
   if(leaf_capacity(i,left)){leafcapacityprune++;return;}
   if(extra_prefix(i,left,cap)){mergeprune++;return;}
   int remrows=p-i-1;
   int lo=max(1,(left+p-i-1)/(p-i)),hi=min({cap,left-remrows,q,D});
   if(i==0)lo=hi=D;
   pgn[i]=ngs;for(int k=0;k<ngs;k++)pgroups[i][k]=((1u<<gs[k].len)-1)<<(q-gs[k].start-gs[k].len);
   int suff[29]{};for(int k=ngs-1;k>=0;k--)suff[k]=suff[k+1]+(gs[k].deg<CD?gs[k].len:0);
   for(int deg=hi;deg>=lo;deg--){
     if(left-deg>remrows*deg||deg>suff[0])continue;
     Group ng[28]; choose(i,left,deg,0,deg,0,0,gs,ngs,suff,ng,0);
   }
 }
 void choose(int i,int left,int deg,int k,int rem,Mask rm,int empty,const Group* gs,int ngs,const int* suff,Group* ng,int ngn){
   if(k==ngs){
     if(rem||empty>left-deg)return;
     if(i&&pc(rows[i-1])==deg&&rm<rows[i-1])return;
     if(i&&deg==1&&rows[i-1]==rm){twinprune++;return;}
     if(!prefix_canonical(i,rm,deg)){canonicalprune++;return;}
     if(merge_rows(i,rm)){mergeprune++;return;}
     if(!extend_pack(packs[i],rm,packs[i+1])){rowsprune++;return;}
     rows[i]=rm;
     leaf_columns[i+1]=leaf_columns[i]|(deg==1?rm:0);
     Mask merged=0;int nc=0;
     for(int z=0;z<component_count[i];z++){
       Mask c=components[i][z];
       if(c&rm)merged|=c;else components[i+1][nc++]=c;
     }
     assert(merged);components[i+1][nc++]=merged;component_count[i+1]=nc;
     Mask ds=0;for(int j=0;j<i;j++)if(!(rows[j]&rm)){ds|=1u<<j;disj[j]|=1u<<i;}disj[i]=ds;
     for(Mask v=rm;v;v&=v-1){int j=ctz(v);cols[j]|=1u<<i;cd[j]++;}
     if(partialcol(p-i-1,left-deg,deg))rec(i+1,left-deg,deg,ng,ngn);else partialcolprune++;
     for(Mask v=rm;v;v&=v-1){int j=ctz(v);cols[j]^=1u<<i;cd[j]--;}
     for(Mask v=ds;v;v&=v-1)disj[ctz(v)]^=1u<<i;
     disj[i]=0;
     return;
   }
   const auto& g=gs[k];int cap=g.deg<CD?g.len:0;
   int low=max(0,rem-suff[k+1]),high=min(cap,rem);
   for(int x=low;x<=high;x++){
     int nn=ngn,ne=empty;
     if(g.len>x){ng[nn++]={g.start,g.len-x,g.deg,g.pref};if(!g.deg)ne+=g.len-x;}
     Mask add=0;if(x){ng[nn++]={g.start+g.len-x,x,g.deg+1,g.pref|(1u<<i)};add=((1u<<x)-1)<<(q-g.start-g.len);}
     choose(i,left,deg,k+1,rem-x,rm|add,ne,gs,ngs,suff,ng,nn);
   }
 }
 void run(){ t=m-20;CD=D-(p>q);if(D<4||D>=t||m>p*D||m>q*CD||D>q)return;
   if(extra()){
     int cr=m-p-q+1;
     // Critical row-intersection argument in the proof: min required cycle rank is 5, 6 or 8.
     if(cr<=4||(CD<=4&&cr<=5)||(CD<=3&&cr<=7))return;
     if(m-p-D+2<=6||m-q<=6)return;
   }
   Group gs{0,q,0,0};packs[0]={0};component_count[0]=q;
   for(int j=0;j<q;j++)components[0][j]=1u<<j;
   rec(0,m,D,&gs,1); }
};
int main(int argc,char**argv){int only=argc>1?atoi(argv[1]):0;int onlym=argc>2?atoi(argv[2]):0;int onlyq=argc>3?atoi(argv[3]):0;int onlyd=argc>4?atoi(argv[4]):0;
 for(int p=7;p<=21;p++){if(only&&p!=only)continue;for(int q=7;q<=28-p;q++){if(onlyq&&q!=onlyq)continue;for(int m=max(25,p+q-1);m<=27;m++){if(onlym&&m!=onlym)continue;for(int d=4;d<=m-21;d++){if(onlyd&&d!=onlyd)continue;Search s; s.p=p;s.q=q;s.m=m;s.D=d;s.run();printf("COUNT %d %d %d %d %llu %llu %llu %llu %llu %llu %llu %llu %llu %llu %llu %llu %llu %llu %llu\n",p,q,m,d,(unsigned long long)s.nodes,(unsigned long long)s.rowsprune,(unsigned long long)s.partialcolprune,(unsigned long long)s.leaves,(unsigned long long)s.colprune,(unsigned long long)s.conn,(unsigned long long)s.mixedprune,(unsigned long long)s.bad,(unsigned long long)s.mergeprune,(unsigned long long)s.canonicalprune,(unsigned long long)s.twinprune,(unsigned long long)s.matchprune,(unsigned long long)s.leafprune,(unsigned long long)s.connectprune,(unsigned long long)s.leafcapacityprune);fflush(stdout);}}}}return 0;}


