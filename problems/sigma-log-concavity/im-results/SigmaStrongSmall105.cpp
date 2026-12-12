// Exhaustive strong index-three certificate for connected bipartite subcubic
// graphs: all n<=8, cubic n<=20, and deficiency 3 n<=15.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <vector>
#ifdef __BMI2__
#include <immintrin.h>
#endif
using namespace std;
using u64=uint64_t; using u128=__uint128_t;
int l,r, rows[16], col[16]; vector<int> triples;
u64 total_count,connected_count, min_a,min_b,min_p3,min_p4;
int pc(unsigned x){return __builtin_popcount(x);}
int ctz(unsigned x){return __builtin_ctz(x);}
unsigned spread(unsigned x){unsigned y=0;for(;x;x&=x-1)y|=3u<<(2*ctz(x));return y;}
unsigned deposit(unsigned x,unsigned mask){
#ifdef __BMI2__
 return _pdep_u32(x,mask);
#else
 unsigned z=0;for(;mask;mask&=mask-1,x>>=1)if(x&1)z|=mask&-mask;return z;
#endif
}
unsigned extract(unsigned x,unsigned mask){
#ifdef __BMI2__
 return _pext_u32(x,mask);
#else
 unsigned z=0,b=1;for(;mask;mask&=mask-1,b<<=1)if(x&(mask&-mask))z|=b;return z;
#endif
}
struct Factor{unsigned scope;vector<u64> values;};
bool connected(){
 unsigned a=1,b=0;while(true){unsigned aa=a,bb=b;
 for(int i=0;i<l;i++)if((a>>i)&1)b|=rows[i];
 for(int i=0;i<l;i++)if(rows[i]&b)a|=1u<<i;
 if(a==aa&&b==bb)return a==(1u<<l)-1&&b==(1u<<r)-1;
 }
}
// Condition left vertex zero to colour zero; colour symmetry restores q.
u64 colour_count(int q){
 vector<Factor> fs; unsigned active=((1u<<l)-1)&~1u;
 for(int j=0;j<r;j++){
  unsigned nb=0;for(int i=0;i<l;i++)if((rows[i]>>j)&1)nb|=1u<<i;
  assert(nb!=0);unsigned scope=nb&~1u;Factor f{scope,vector<u64>(1u<<(2*pc(scope)))};
  for(unsigned a=0;a<f.values.size();a++){
   unsigned used=nb&1u;unsigned z=a;bool valid=true;
   for(int i=0;i<pc(scope);i++,z>>=2){unsigned c=z&3;if(c>=unsigned(q)){valid=false;break;}used|=1u<<c;}
   if(valid)f.values[a]=q-pc(used);
  }
  fs.push_back(move(f));
 }
 while(active){
  int best=-1, width=100;unsigned uni=0;
  for(unsigned x=active;x;x&=x-1){unsigned bit=x&-x,u=bit;for(auto const& f:fs)if(f.scope&bit)u|=f.scope;
   if(pc(u)<width){best=ctz(bit);width=pc(u);uni=u;}}
  assert(best>=0);unsigned bit=1u<<best,remain=uni&~bit;
  Factor out{remain,vector<u64>(1u<<(2*pc(remain)))};
  vector<int> involved;vector<unsigned> masks;
  for(unsigned i=0;i<fs.size();i++)if(fs[i].scope&bit){involved.push_back(i);masks.push_back(spread(fs[i].scope));}
  unsigned rm=spread(remain);
  for(unsigned a=0;a<out.values.size();a++){
   unsigned g=deposit(a,rm);u64 sum=0;
   // Invalid colours on a remaining variable cannot occur in a later valid sum.
   for(int c=0;c<q;c++){
    unsigned h=g|(unsigned(c)<<(2*best));u64 prod=1;
    for(unsigned t=0;t<involved.size();t++)prod*=fs[involved[t]].values[extract(h,masks[t])];
    sum+=prod;
   }
   out.values[a]=sum;
  }
  for(int t=int(involved.size())-1;t>=0;t--)fs.erase(fs.begin()+involved[t]);
  fs.push_back(move(out));active&=~bit;
 }
 u64 ans=q;for(auto const& f:fs){assert(f.scope==0&&f.values.size()==1);ans*=f.values[0];}return ans;
}
// Independent direct count, optional sanity check for every graph with l<=4.
u64 direct_count(int q){u64 ans=0;unsigned lim=1;for(int i=0;i<l;i++)lim*=q;
 for(unsigned a=0;a<lim;a++){
  unsigned z=a;int colours[16];for(int i=0;i<l;i++){colours[i]=z%q;z/=q;}
  u64 prod=1;for(int j=0;j<r;j++){unsigned used=0;for(int i=0;i<l;i++)if((rows[i]>>j)&1)used|=1u<<colours[i];prod*=q-pc(used);}ans+=prod;
 }return ans;}
void test(){
 ++total_count;if(!connected())return;++connected_count;
 u64 p3=colour_count(3),p4=colour_count(4);
 if(l<=4){assert(p3==direct_count(3));assert(p4==direct_count(4));}
 assert(p3>=6&&p3%6==0&&p4>=12&&p4%12==0);
 u64 s3=p3/6-1;assert(p4>=12+24*s3&&(p4-12-24*s3)%24==0);u64 s4=(p4-12-24*s3)/24;
 assert(u128(s3)*s3>=2*s4);
 assert(u128(p3)*p3>=3*p4);
 if(l==r&&all_of(rows,rows+l,[](int x){return pc(x)==3;})&&all_of(col,col+r,[](int x){return x==3;})) assert(u128(p3)*p3>=4*p4);
 if(s4&&(!min_b||u128(s3)*s3*min_b<u128(min_a)*s4)){min_a=s3*s3;min_b=s4;min_p3=p3;min_p4=p4;}
}
void cubic_rec(int depth,unsigned eq,int last){
 if(depth==l){for(int j=0;j<r;j++)assert(col[j]==3);test();return;}
 unsigned banned=0,required=0;int rem=l-depth;
 for(int j=0;j<r;j++){if(col[j]==3)banned|=1u<<j;else if(3-col[j]==rem)required|=1u<<j;else if(3-col[j]>rem)return;}
 if(pc(required)>3)return;
 for(int mask:triples){if(mask>last)continue;if((mask&banned)||(mask&required)!=required)continue;
  // In an equal-prefix adjacent column pair, earlier (higher bit) comes first.
  if((unsigned(mask)&~(unsigned(mask)>>1)&eq)!=0)continue;
  rows[depth]=mask;for(unsigned x=mask;x;x&=x-1)col[ctz(x)]++;
  cubic_rec(depth+1,eq&~(unsigned(mask)^(unsigned(mask)>>1)),mask);
  for(unsigned x=mask;x;x&=x-1)col[ctz(x)]--;
 }
}
void def3_rec(int depth,unsigned eq,int last){
 if(depth==l){test();return;}
 unsigned banned=0;for(int j=0;j<r;j++)if(col[j]==3)banned|=1u<<j;
 for(int mask:triples){if(mask>last||mask&banned)continue;
  if((unsigned(mask)&~(unsigned(mask)>>1)&eq)!=0)continue;
  rows[depth]=mask;for(unsigned x=mask;x;x&=x-1)col[ctz(x)]++;
  def3_rec(depth+1,eq&~(unsigned(mask)^(unsigned(mask)>>1)),mask);
  for(unsigned x=mask;x;x&=x-1)col[ctz(x)]--;
 }
}
void reset(){total_count=connected_count=min_a=min_b=min_p3=min_p4=0;fill(col,col+16,0);}
void report(const char* type){printf("%s %d+%d: matrices %llu connected %llu min S3^2/S4 %llu/%llu at P3=%llu P4=%llu\n",type,l,r,(unsigned long long)total_count,(unsigned long long)connected_count,(unsigned long long)min_a,(unsigned long long)min_b,(unsigned long long)min_p3,(unsigned long long)min_p4);fflush(stdout);}
int main(){
 for(int n=2;n<=8;n++)for(l=1;l<=n/2;l++){
  r=n-l;reset();unsigned lim=1u<<(l*r);for(unsigned a=0;a<lim;a++){
   bool ok=true;fill(col,col+16,0);for(int i=0;i<l;i++){
    rows[i]=(a>>(i*r))&((1u<<r)-1);if(pc(rows[i])>3){ok=false;break;}for(unsigned x=rows[i];x;x&=x-1)if(++col[ctz(x)]>3){ok=false;break;}if(!ok)break;
   }if(ok)test();
  }report("small");
 }
 for(l=3;l<=10;l++){r=l;reset();triples.clear();for(int mask=(1<<r)-1;mask>0;mask--)if(pc(mask)==3)triples.push_back(mask);
  cubic_rec(0,(1u<<(r-1))-1,(1<<r)-1);report("cubic");
 }
 for(l=2;l<=7;l++){r=l+1;reset();triples.clear();for(int mask=(1<<r)-1;mask>0;mask--)if(pc(mask)==3)triples.push_back(mask);
  def3_rec(0,(1u<<(r-1))-1,(1<<r)-1);report("def3");
 }
 puts("PASS: strong inequality for all tested graphs; R>=4 for tested cubic graphs");
}
