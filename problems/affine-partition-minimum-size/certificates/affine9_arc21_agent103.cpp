#include <array>
#include <algorithm>
#include <bitset>
#include <cstdint>
#include <cassert>
#include <iostream>
#include <set>
#include <vector>
using namespace std;
using R=bitset<9>; using B=bitset<81>;
int add(int a,int b){return (a%3+b%3)%3+3*((a/3+b/3)%3);}
int mul(int a,int b){return (a%3*(b%3)+9-a/3*(b/3))%3+3*((a%3*(b/3)+a/3*(b%3))%3);}
int sub(int a,int b){return add(a,add(b,b));}
vector<R> triples;vector<R> reps;array<array<B,84>,9> hits;array<uint64_t,8> nodes{};
void init(){for(int a=0;a<9;++a)for(int b=a+1;b<9;++b)for(int c=b+1;c<9;++c){R r;r.set(a);r.set(b);r.set(c);triples.push_back(r);}set<unsigned long> todo;for(auto r:triples)todo.insert(r.to_ulong());while(!todo.empty()){R r(*todo.begin());reps.push_back(r);set<unsigned long> orb;for(int a=1;a<9;++a)for(int b=0;b<9;++b){R s;for(int x=0;x<9;++x)if(r[x])s.set(add(mul(a,x),b));orb.insert(s.to_ulong());}for(auto x:orb)assert(todo.erase(x)==1);cerr<<"row orbit "<<r<<" size "<<orb.size()<<"\n";}
for(int y=2;y<9;++y)for(int j=0;j<84;++j)for(int x=0;x<9;++x)if(triples[j][x])for(int a=0;a<9;++a)hits[y][j].set(9*a+sub(x,mul(a,y)));}
// all nonhorizontal lines have equation x=a*y+b. One bitset per current count.
// A future row must not meet any already-full (count 3) line. At each line the
// count can rise by at most one per future row. Compute union of viable hits
// for every future row, and reject if any current line cannot reach 3.
bool search(int y,B one,B two,B three){++nodes[y-2];if(y==9)return one.none()&&two.none();vector<int> choices;array<int,81> possible{};for(int z=y;z<9;++z){B u;int k=0;for(int j=0;j<84;++j)if((hits[z][j]&three).none()){++k;u|=hits[z][j];if(z==y)choices.push_back(j);}if(!k)return false;for(int i=0;i<81;++i)if(u[i])++possible[i];}for(int i=0;i<81;++i)if((one[i]&&possible[i]<2)||(two[i]&&possible[i]<1))return false;
for(int j:choices){auto h=hits[y][j];if(search(y+1,(one&~h)|(h&~(one|two|three)),(two&~h)|(one&h),three|(two&h)))return true;}return false;}
int main(){init();for(R r:reps){int j=find(triples.begin(),triples.end(),r)-triples.begin();nodes.fill(0);bool yes=search(3,hits[2][j],B(),B());cout<<r<<" "<<(yes?"YES":"NO")<<" nodes";for(auto n:nodes)cout<<" "<<n;cout<<endl;if(yes)return 1;}cout<<"PASS all row orbits\n";}
