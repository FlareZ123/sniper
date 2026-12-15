#include <map>
#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <fstream>
#include <vector>
using namespace std;
int h,p,l;
int a[32];
long long total[3][8]{}, bad[3][8]{};
int shape_index(int C2){return C2-5;}
bool shape_ok(int c2){return c2>=5&&c2<=(h==14?6:7);}
// DP on prefix state: count completions, used also for pruning.
std::array<long long,33*33*33*3*8> memo;
long long completions(int i,int q,int tw,int r,int c2){
 if(c2>7||tw>l||tw+p-i<l||r>2)return 0;
 if(i==p)return tw==l&&r>0&&shape_ok(c2+(r==2));
 auto &v=memo[(((i*33+q)*33+tw)*3+r)*8+c2];
 if(v!=-1)return v;v=0;
 if(r<2)v+=completions(i+1,q+1,tw+1,r+1,c2);
 if(i+1<p){int x=c2+(r==2);if(q)v+=completions(i+1,q-1,tw,0,x);if(q%2==0)v+=completions(i+1,q,tw,0,x);}
 return v;
}
ofstream out;

struct Row {int birth; vector<int> ends; vector<bool> mandatory;};
using I=__int128;
I fact[33];
I hf;
// word key: marked sorted length triple, then ordinary positive length counts.
struct Key {array<unsigned char,64> data{};bool operator<(const Key &b)const{return data<b.data;}};
struct Eval {int q,C;vector<Row> rows;int length[32]{};uint32_t masks[64]{};map<Key,I> sums;bool failed=false,mixed=false,parity_ok=false;long long configs=0,assigns=0;
 int count(uint32_t x){return __builtin_popcount(x);}
 bool odd_unpaid(int x,int y,int z){uint32_t X=masks[x],Y=masks[y],Z=masks[z];int M=count(X)*count(Y)*count(Z)-count(X&Y)*count(Z)-count(X&Z)*count(Y)-count(Y&Z)*count(X)+2*count(X&Y&Z);return M>h*(1<<(C-3));}
 void add(int j,int k,int t){
  int ds[3]={length[j+1],length[k+1],length[t+1]};if(ds[0]==ds[1]&&ds[1]==ds[2])return;if(!odd_unpaid(ds[0],ds[1],ds[2]))return;sort(ds,ds+3);
  int actual[32];copy(length,length+p,actual);actual[j+1]=actual[k+1]=actual[t+1]=0;
  int counts[64]{};I den[64];fill(den,den+64,I(1));
  for(int x=0;x<p;x++)if(a[x]){int D=actual[x];++counts[D];if(a[x]==1)den[D]*=counts[D];}
  int z=counts[0],m=h+2-z;if(z<4||m<2||m>h-2)return;
  // In each unmarked pair both zeros are ordered. Swaps commute with singleton blockers.
  for(int i=0;i<p-1;i++)if(a[i]==2&&a[i+1]==2&&i!=j&&i!=k&&i!=t&&actual[i]==0&&actual[i+1]==0)den[0]*=2;
  I weight=1;Key key;for(int i=0;i<3;i++)key.data[i]=ds[i];
  for(int D=0;D<64;D+=2)if(counts[D]){assert(fact[counts[D]]%den[D]==0);weight*=fact[counts[D]]/den[D];key.data[3+D/2]=counts[D];}
  ++assigns;I &sum=sums[key];sum+=weight;if(sum>hf)failed=true;
 }
 void final(){++configs;int ts[32],T=0;for(int i=0;i<p-1;i++)if(a[i]==2&&a[i+1]==2&&length[i+1]>0)ts[T++]=i;
  for(int i=0;i<T;i++)for(int j=i+1;j<T;j++)for(int k=j+1;k<T;k++){add(ts[i],ts[j],ts[k]);if(failed)return;}
 }
 void walk(int ri,int ei,int start){if(failed)return;if(ri==(int)rows.size()){final();return;}auto &row=rows[ri];int x=row.ends[ei];bool man=row.mandatory[ei];
  if(!man){length[x]=0;walk(ri,ei+1,start);if(failed)return;}
  if((x-start)%2||x<=start)return;length[start]=x-start;
  if(ei+1==(int)row.ends.size()){if(ri+1==(int)rows.size())final();else walk(ri+1,0,rows[ri+1].birth);}else walk(ri,ei+1,x);
  length[start]=0;
 }
 void eval(){int dq[80],f=36,b=36;bool first[32]{};int rowid[32];fill(rowid,rowid+32,-1);
  for(int x=0;x<p+q;x++){
   bool A=x<p&&a[x]!=0,E=!(x>0&&x-1<p&&a[x-1]==2);
   if(A&&!E){int id=rows.size();rows.push_back(Row{x,{},{}});rowid[x]=id;first[x]=true;if(a[x]==2)dq[--f]=x;else dq[b++]=x;continue;}
   if(!E||f==b)continue;int birth=dq[f],id=rowid[birth];bool man=!A||a[x]==1;int D=x-birth;
   if(first[birth]&&birth>0&&a[birth]==2&&a[birth-1]==2&&D>0&&D%2==0)masks[D]|=1u<<(birth-1);
   // Every retained cut has parity of its birth. Incompatible optional cuts omitted; incompatible mandatory impossible.
   if(D%2){if(man)return;continue;}
   rows[id].ends.push_back(x);rows[id].mandatory.push_back(man);
   if(!A){first[birth]=false;++f;}else if(a[x]==1){first[birth]=false;dq[b++]=dq[f++];}
  }
  assert(f==b);parity_ok=true;
  int ds[32],nd=0;for(int d=2;d<p+q;d+=2)if(masks[d])ds[nd++]=d;
  for(int i=0;i<nd;i++)for(int j=i;j<nd;j++)for(int k=j;k<nd;k++)if(i!=k&&odd_unpaid(ds[i],ds[j],ds[k]))mixed=true;
  if(!mixed)return;
  if(rows.empty())return;walk(0,0,rows[0].birth);
 }
};
long long all_configs[3]{},all_assigns[3]{},mixed_states[3][8]{},parity_reject[3]{};
void check(int q,int C2){
 int si=shape_index(C2);++total[h-12][si];Eval e{q,C2};e.eval();
 if(e.mixed)++mixed_states[h-12][si];if(!e.parity_ok)++parity_reject[h-12];
 all_configs[h-12]+=e.configs;all_assigns[h-12]+=e.assigns;
 if(e.failed){++bad[h-12][si];out<<h<<' '<<C2<<' ';for(int x=0;x<p;x++)out<<a[x];out<<'\n';}
}
void gen(int i,int q,int tw,int r,int c2){
 if(!completions(i,q,tw,r,c2))return;
 if(i==p){check(q,c2+(r==2));return;}
 if(r<2){a[i]=2;gen(i+1,q+1,tw+1,r+1,c2);}
 if(i+1<p){int x=c2+(r==2);if(q){a[i]=0;gen(i+1,q-1,tw,0,x);}if(q%2==0){a[i]=1;gen(i+1,q,tw,0,x);}}
}
int main(int argc,char**argv){
 fact[0]=1;for(int i=1;i<33;i++)fact[i]=fact[i-1]*i;
 out.open(argc>1?argv[1]:"/tmp/j3_residuals.txt");assert(out);
 int hstart=argc>2?atoi(argv[2]):12,hend=argc>2?hstart:14;assert(hstart>=12&&hend<=14);
 const long long expected[3]={704157,3404778,11594253};
 const long long expected_mixed[3]={0,2252,25562};
 const long long expected_configs[3]={0,1083648,23325696};
 const long long expected_assigns[3]={0,5206584,105053712};
 for(h=hstart;h<=hend;h++){
  p=2*h;l=h+2;hf=fact[h];memo.fill(-1);
  auto n=completions(0,0,0,0,0);assert(n==expected[h-12]);
  cerr<<"h="<<h<<" expected "<<n<<endl;gen(0,0,0,0,0);
  long long sum=0,mix=0;
  for(int i=0;i<8;i++){if(total[h-12][i])cerr<<" pairs "<<i+5<<" states "<<total[h-12][i]<<" mixed "<<mixed_states[h-12][i]<<" bad "<<bad[h-12][i]<<endl;sum+=total[h-12][i];mix+=mixed_states[h-12][i];assert(!bad[h-12][i]);}
  assert(sum==n);assert(mix==expected_mixed[h-12]);
  cerr<<"configs "<<all_configs[h-12]<<" assignments "<<all_assigns[h-12]<<" parity rejects "<<parity_reject[h-12]<<endl;
  assert(all_configs[h-12]==expected_configs[h-12]);assert(all_assigns[h-12]==expected_assigns[h-12]);
 }
 cerr<<"PASS all requested h cells"<<endl;
}
