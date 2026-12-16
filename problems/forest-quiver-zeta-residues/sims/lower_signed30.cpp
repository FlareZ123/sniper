// Exact signed lower-level test for two maximum sibling arms, A <= 120.
#define main lower_level_main
#include "lower_level30.cpp"
#undef main
int main(){
 U order=1;for(int i=0;i<10;i++)order*=41;--order;
 assert(powmod(41,10,11)==1&&powmod(41,5,11)!=1&&powmod(41,2,11)!=1);
 assert(powmod(20,20,41)==1&&powmod(20,10,41)!=1&&powmod(20,4,41)!=1);
 std::array<std::array<F,3>,10> a;
 for(int i=0;i<10;i++){
  int t=1089-11*(i+1);assert(t%11==0);
  F u=mon(t/11,powmod(20,t%20,41)),num=add(one(),u),den=add(one(),u,-1);
  a[i][1]=one();a[i][2]=mul(num,power(den,order-1));a[i][0]=mul(den,power(num,order-1));
  assert(mul(a[i][2],den)==num&&mul(a[i][0],num)==den&&mul(a[i][2],a[i][0])==one());
 }
 std::unordered_map<F,int,Hash> left;
 for(int c=0;c<243;c++){int n=c;F v=one();for(int i=0;i<5;i++){v=mul(v,a[i][n%3]);n/=3;}left.emplace(v,c);}
 U hits=0;F target=mon(0,40);
 for(int c=0;c<243;c++){int n=c;F v=target;for(int i=5;i<10;i++){v=mul(v,a[i][2-n%3]);n/=3;}auto it=left.find(v);if(it!=left.end()){hits++;std::cout<<"HIT "<<it->second<<' '<<c<<'\n';}}
 std::cout<<"SIGNED "<<left.size()<<" 243 "<<hits<<'\n';assert(hits==0);
}
