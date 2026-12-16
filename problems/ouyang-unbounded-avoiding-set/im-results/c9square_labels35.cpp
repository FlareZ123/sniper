// Complete central/centered-factorization classification in C9 x C9.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <set>
#include <vector>
using namespace std;
int addtab[81][81],negtab[81];
int sub(int x,int y){return addtab[x][negtab[y]];}
using S5=array<int,5>;
uint64_t code(S5 s){sort(s.begin(),s.end());uint64_t r=0;for(int x:s)r=(r<<7)|x;return r;}
bool central(const S5&s){
 bool seen[81]{};seen[0]=true;
 for(int i=0;i<5;++i)for(int j=0;j<5;++j)if(i!=j){int x=sub(s[i],s[j]);if(seen[x])return false;seen[x]=true;}
 for(int i=0;i<5;++i)for(int j=i+1;j<5;++j)
  for(int p=0;p<5;++p)for(int q=p+1;q<5;++q)
   if(p!=i&&p!=j&&q!=i&&q!=j){int x=sub(addtab[s[i]][s[j]],addtab[s[p]][s[q]]);if(seen[x])return false;seen[x]=true;}
 return true;
}
bool centered(const S5&s,int center){
 vector<int> sums{0};
 for(int x:s)if(x!=center){
  int d=sub(x,center),dd=addtab[d][d];vector<int> next;
  for(int u:sums){next.push_back(u);next.push_back(addtab[u][d]);next.push_back(addtab[u][dd]);}
  sums=move(next);
 }
 bool seen[81]{};for(int x:sums){if(seen[x])return false;seen[x]=true;}return true;
}
int main(){
 for(int x=0;x<81;++x)for(int y=0;y<81;++y)addtab[x][y]=(x%9+y%9)%9+9*((x/9+y/9)%9);
 for(int x=0;x<81;++x)negtab[x]=(9-x%9)%9+9*((9-x/9)%9);
 const S5 seed={0,1,9,12,35};assert(central(seed));for(int z:seed)assert(!centered(seed,z));
 set<uint64_t> orbit;int automorphisms=0;
 for(int a=0;a<9;++a)for(int b=0;b<9;++b)for(int c=0;c<9;++c)for(int d=0;d<9;++d)
  if((a*d-b*c)%3){
   ++automorphisms;
   for(int z:seed){S5 image;for(int i=0;i<5;++i){int u=sub(seed[i],z);image[i]=(a*(u%9)+b*(u/9))%9+9*((c*(u%9)+d*(u/9))%9);}orbit.insert(code(image));}
  }
 assert(automorphisms==3888&&orbit.size()==3240);
 int passed=0,with_center=0,without_center=0;
 for(int a=1;a<78;++a)for(int b=a+1;b<79;++b)for(int c=b+1;c<80;++c)for(int d=c+1;d<81;++d){
  S5 s={0,a,b,c,d};if(!central(s))continue;++passed;
  bool good=false;for(int z:s)if(centered(s,z)){good=true;break;}
  if(good)++with_center;else{++without_center;assert(orbit.count(code(s)));}
 }
 assert(passed==197640&&with_center==194400&&without_center==3240);
 cout<<"C9xC9 central="<<passed<<" centered="<<with_center<<" noncentered="<<without_center
     <<" noncentered_affine_orbits=1 orbit_size="<<orbit.size()<<" automorphisms="<<automorphisms<<"\n";
 return 0;
}
