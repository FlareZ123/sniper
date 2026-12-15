#include <array>
#include <atomic>
#include <bit>
#include <cstdint>
#include <iostream>
#include <stdexcept>
#include <thread>
#include <vector>
#include <algorithm>
using U=uint64_t;
std::array<U,64> nb{};U D=0,R=0,base=0;
struct Counts {U all=0,weight=0,defects=0,cap=0,opposite=0,found=0; Counts& operator+=(const Counts& o){all+=o.all;weight+=o.weight;defects+=o.defects;cap+=o.cap;opposite+=o.opposite;found+=o.found;return *this;}};
U choose(unsigned n,unsigned k){if(k>n)return 0;U v=1;for(unsigned i=1;i<=k;i++)v=v*(n-i+1)/i;return v;}
void check(U f,Counts& c){
 ++c.all;if(std::popcount(f)!=15)return;++c.weight;
 U d=D;while(d){U b=d&-d;d^=b;if(std::popcount(f&nb[std::countr_zero(b)])!=1)return;}++c.defects;
 U g=0;
 for(unsigned v=0;v<64;v++){
  int a=std::popcount(f&nb[v]);if(a>3)return;
  if(a<2&&!(D>>v&1))g|=U(1)<<v;
 }
 ++c.cap;if(std::popcount(g)!=15)throw std::runtime_error("unexpected saturated opposite size");
 for(unsigned v=0;v<64;v++)if(!(f>>v&1)&&std::popcount(g&nb[v])<(R>>v&1?1:2))return;
 ++c.opposite;++c.found;
 std::cerr<<"WITNESS f="<<f<<" g="<<g<<'\n';
}
void enumerate(U av,int left,U f,Counts& c){if(!left){check(f,c);return;}while(std::popcount(av)>=left){U b=av&-av;av^=b;enumerate(av,left-1,f^nb[std::countr_zero(b)],c);}}
struct Task{U av,f,leaves;};
int main(int argc,char**argv){
 if(argc!=3){std::cerr<<"case batch\n";return 2;}int mode=std::stoi(argv[1]),batch=std::stoi(argv[2]);if(mode<0||mode>1||batch<0||batch>=12)return 2;
 for(unsigned v=0;v<64;v++)for(unsigned g:{1u,2u,4u,8u,16u,32u,63u})nb[v]|=U(1)<<(v^g);
 D=1|(U(1)<<3)|(U(1)<<(mode?12:5));R=(U(1)<<1)|(U(1)<<2)|(U(1)<<4)|(mode?(U(1)<<8):0);
 U d=D;while(d){U b=d&-d;d^=b;base^=nb[std::countr_zero(b)];}
 std::array<std::vector<Task>,12> batches;std::array<U,12> masses{};
 U a=~D;while(std::popcount(a)>=10){U i=a&-a;a^=i;U b=a;while(std::popcount(b)>=9){U j=b&-b;b^=j;U mass=choose(std::popcount(b),8);auto k=std::min_element(masses.begin(),masses.end())-masses.begin();batches[k].push_back({b,base^nb[std::countr_zero(i)]^nb[std::countr_zero(j)],mass});masses[k]+=mass;}}
 U total=0;for(U x:masses)total+=x;if(total!=90177170226ULL)throw std::runtime_error("bad partition");
 std::atomic_size_t next=0;std::array<Counts,4> cc{};std::array<std::thread,4> threads;
 for(unsigned t=0;t<4;t++)threads[t]=std::thread([&,t]{for(;;){auto i=next.fetch_add(1);if(i>=batches[batch].size())break;auto& task=batches[batch][i];U prev=cc[t].all;enumerate(task.av,8,task.f,cc[t]);if(cc[t].all-prev!=task.leaves)throw std::runtime_error("bad task count");}});
 for(auto& th:threads)th.join();
 Counts c;for(auto& x:cc)c+=x;
 std::cout<<"case="<<mode<<" batch="<<batch<<" all="<<c.all<<" weight="<<c.weight<<" defects="<<c.defects<<" cap="<<c.cap<<" opposite="<<c.opposite<<" found="<<c.found<<std::endl;
 if(c.all!=masses[batch]||c.found)return 1;
}
