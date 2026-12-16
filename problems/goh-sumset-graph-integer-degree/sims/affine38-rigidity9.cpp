#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using U=uint64_t;using I=uint64_t;
const U M=(1ULL<<19)-1,ALL=(1ULL<<38)-1;
U rot19(U x,int d){return ((x<<d)|(x>>(19-d)))&M;}
U tr(U x,int d){int r=d%19;U a=rot19(x&M,r),b=rot19(x>>19,r);return d>=19?b|(a<<19):a|(b<<19);}
int plus(int x,int y){return ((x/19)^(y/19))*19+(x%19+y%19)%19;}
int neg(int x){return x/19*19+(19-x%19)%19;}
int pop(U x){return std::popcount(x);}
struct Row{int b0,b1,c0,c1,s0,s1;};
I colors=0,poolpass=0,nodes=0,full=0,periodic=0,aperiodic=0;
std::vector<U> sub[20];
std::vector<int> ys;std::vector<U> shifts;std::vector<U> selfs;int G;Row rr;U C;
bool ok(U S){if(pop(S&M)>rr.s0||pop(S>>19)>rr.s1)return false;for(unsigned i=0;i<ys.size();i++)if(pop(S&shifts[i]&~selfs[i])>G)return false;return true;}
void dfs(U pool,U B,U S,int r0,int r1){nodes++;
 if(!r0&&!r1){if(pop(S&M)!=rr.s0||pop(S>>19)!=rr.s1)return;full++;if((S&M)==(S>>19)){periodic++;return;}aperiodic++;std::cout<<"WITNESS "<<C<<" "<<B<<" "<<S<<"\n";return;}
 if(pop(pool&M)<r0||pop(pool>>19)<r1)return;
 if(!r0)pool&=M<<19;
 else pool&=ALL;
 U eligible=r0?pool&M:pool>>19;
 while(eligible){int y=std::countr_zero(eligible)+(r0?0:19);eligible&=eligible-1;U bit=1ULL<<y;pool&=~bit;
  U T=S|tr(C|B,y)|(1ULL<<plus(y,y));
  if(ok(T))dfs(pool,B|bit,T,r0-(y<19),r1-(y>=19));
 }
}
void process(U c0,U c1){colors++;C=c0|(c1<<19);G=rr.c0+rr.c1-8; // ordinary delta >=7
 U pool=ALL^C;
 for(int d=1;d<38;d++)if(d<=neg(d)&&pop(C&tr(C,d))>G+1){pool&=~(tr(C,d)|tr(C,neg(d)));if(pop(pool&M)<rr.b0||pop(pool>>19)<rr.b1)return;}
 ys.clear();shifts.clear();selfs.clear();for(U x=C;x;x&=x-1){int y=std::countr_zero(x);ys.push_back(y);shifts.push_back(tr(C,y));selfs.push_back(1ULL<<plus(y,y));}
 U good=0;for(U x=pool;x;x&=x-1){int y=std::countr_zero(x);if(ok(tr(C,y)|(1ULL<<plus(y,y))))good|=1ULL<<y;}
 if(pop(good&M)<rr.b0||pop(good>>19)<rr.b1)return;poolpass++;
 dfs(good,0,0,rr.b0,rr.b1);
}
int main(){for(U x=0;x<=M;x++){int n=pop(x);if(n>=3&&n<=5)sub[n].push_back(x);}std::vector<Row> rows={{3,3,4,4,10,12},{3,3,4,4,11,11},{3,3,4,4,12,10},{3,3,5,3,11,11},{3,3,5,4,11,11},{3,3,5,5,11,11}};
 for(auto r:rows){rr=r;for(U c0:sub[r.c0])if((c0&3)==3)for(U c1:sub[r.c1])process(c0,c1);std::cout<<r.c0<<","<<r.c1<<" s="<<r.s0<<","<<r.s1<<" colors="<<colors<<" poolpass="<<poolpass<<" nodes="<<nodes<<" full="<<full<<" periodic="<<periodic<<" aperiodic="<<aperiodic<<std::endl;}
 assert(!aperiodic);
}
