#include "matching.hpp"
#include <cassert>
#ifdef NDEBUG
#error Assertions must be enabled
#endif
#include <cstdint>
#include <fstream>
#include <chrono>
using U=unsigned long;using Br=std::pair<U,U>;using std::vector;constexpr unsigned B=40;constexpr U one=1UL<<B;
int eval(const V&a,U x){Z u=x;u*=u;u*=u;u=-u;Z z=a.back(),v;for(int k=(int)a.size()-2;k>=0;k--){z*=u;mpz_mul_2exp(v.get_mpz_t(),a[k].get_mpz_t(),4*B*(a.size()-1-k));z+=v;}return sgn(z);}
int main(int argc,char**argv){int last=argc>1?atoi(argv[1]):532;vector<V>ms;for(int k=0;k<=(last+1)/2;k++)ms.push_back(matches(k));int start=1;vector<Br> bs;long long checks=0,steps=0;if(argc>2){std::ifstream in(argv[2]);int count;in>>start>>checks>>steps>>count;assert(in&&count==start/2);for(int i=0;i<count;i++){U l,h;in>>l>>h;assert(in);bs.emplace_back(l,h);}}V a=row(start,ms);auto begin=std::chrono::steady_clock::now();for(int n=start;n<=last;n++){V b=row(n+1,ms);int K=a.size()-1,J=b.size()-1;assert(J==K||J==K+1);assert((int)bs.size()==K);vector<Br> newbs;U prev=0;for(int j=1;j<=K;j++){auto[l,h]=bs[j-1];int s=(j%2)?-1:1;assert(l>prev||l==0);assert(eval(a,l)==-s&&eval(a,h)==s);while(eval(b,l)!=s||eval(b,h)!=s){assert(h-l>2);U m=l+(h-l)/2;int c=eval(a,m);steps++;if(c==-s)l=m;else if(c==s)h=m;else{l=m-1;h=m+1;assert(eval(a,l)==-s&&eval(a,h)==s);assert(eval(b,l)==s&&eval(b,h)==s);break;}}assert(eval(b,l)==s&&eval(b,h)==s);assert(prev<l);newbs.emplace_back(prev,l);prev=h;checks++;}if(J>K){U end=std::max(one,prev+one);int s=(J%2)?-1:1;while(eval(b,end)!=s){assert(end<~0UL/2);end*=2;}newbs.emplace_back(prev,end);}bs=std::move(newbs);a=std::move(b);if(n%10==0||n==last)std::cerr<<n<<" pairs, "<<checks<<" old roots, "<<steps<<" subdivisions, "<<std::chrono::duration<double>(std::chrono::steady_clock::now()-begin).count()<<" sec\n";}if(argc>3){std::ofstream out(argv[3]);out<<last+1<<" "<<checks<<" "<<steps<<" "<<bs.size()<<"\n";for(auto[l,h]:bs)out<<l<<" "<<h<<"\n";}std::cout<<"PASS "<<last<<" pairs "<<checks<<" roots "<<steps<<" subdivisions\n";}
