#include <algorithm>
#include <array>
#include <bitset>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <set>
#include <vector>
using namespace std; constexpr int N=720;using Perm=array<int,6>;using Bits=bitset<N>;vector<Perm> perms;map<Perm,int> idx;array<array<uint16_t,N>,N> mul;array<int,N> inv;struct Group{Bits elements;vector<int> gens;};using Key=array<uint64_t,12>;
Key key(const Bits& b){Key k{};for(int i=0;i<N;i++)if(b[i])k[i/64]|=uint64_t(1)<<(i%64);return k;}
Group closure(vector<int> gens){Bits b;b[0]=1;vector<int> v{0};for(size_t i=0;i<v.size();i++)for(int g:gens){int h=mul[v[i]][g];if(!b[h]){b[h]=1;v.push_back(h);}}return {b,move(gens)};}
bool transitive(const Bits& b){bitset<6> orb;for(int g=0;g<N;g++)if(b[g])orb[perms[g][0]]=1;return orb.all();}
Bits conjugate(const Bits& b,int g){Bits c;for(int h=0;h<N;h++)if(b[h])c[mul[mul[g][h]][inv[g]]]=1;return c;}
int main(){Perm p{0,1,2,3,4,5};do{idx[p]=perms.size();perms.push_back(p);}while(next_permutation(p.begin(),p.end()));for(int i=0;i<N;i++)for(int j=0;j<N;j++){Perm q;for(int k=0;k<6;k++)q[k]=perms[i][perms[j][k]];mul[i][j]=idx.at(q);if(mul[i][j]==0)inv[i]=j;}
vector<Group> gs{closure({})};set<Key> seen{key(gs[0].elements)};for(size_t t=0;t<gs.size();t++){Group h=gs[t];Bits skip=h.elements;for(int g=1;g<N;g++)if(!skip[g]){for(int a=0;a<N;a++)if(h.elements[a])skip[mul[a][g]]=1;auto gens=h.gens;gens.push_back(g);Group k=closure(move(gens));if(seen.insert(key(k.elements)).second)gs.push_back(move(k));}}
set<Key> done;int count=0;for(auto& h:gs)if(transitive(h.elements)&&!done.count(key(h.elements))){count++;for(int g=0;g<N;g++)done.insert(key(conjugate(h.elements,g)));cout<<h.elements.count();for(int g:h.gens){cout<<" ";for(int x:perms[g])cout<<x;}cout<<"\n";}cerr<<gs.size()<<" subgroups "<<done.size()<<" transitive "<<count<<" classes\n";}
