#include <array>
#include <vector>
#include <algorithm>
#include <iostream>
#include <cstdint>
#include <map>
#include <set>
#include <cassert>
using namespace std;using A=array<int,4>;using B=array<uint64_t,12>;
vector<array<int,6>> ranks;
vector<B> masks(A e){vector<B>out;sort(e.begin(),e.end());do{B b={};for(int i=0;i<720;i++){int d=0;for(int z=0;z<3;z++)d+=ranks[i][e[z]]>ranks[i][e[z+1]];if(d<=1)b[i/64]|=1ull<<(i%64);}out.push_back(b);}while(next_permutation(e.begin(),e.end()));return out;}
using P=pair<B,vector<B>>;
vector<P> eq(A a,A b){map<B,set<B>>s;for(B x:masks(a))for(B y:masks(b)){B z;for(int i=0;i<12;i++)z[i]=~(x[i]^y[i]);z[11]&=(1ull<<16)-1;s[z].insert(x);}vector<P>out;for(auto&[k,v]:s)out.emplace_back(k,vector<B>(v.begin(),v.end()));return out;}
int cnt(B b){int k=0;for(auto x:b)k+=__builtin_popcountll(x);return k;}
int main(){array<int,6>p={0,1,2,3,4,5};do{array<int,6>r;for(int i=0;i<6;i++)r[p[i]]=i;ranks.push_back(r);}while(next_permutation(p.begin(),p.end()));auto a=eq({0,2,3,4},{0,2,3,5}),b=eq({0,1,3,4},{0,1,3,5}),c=eq({0,1,2,4},{0,1,2,5});auto eab=masks({0,3,4,5});int best=0,beststrong=0;long long cases=0,ge=0,strong=0;for(auto&x:a)for(auto&y:b){B z;for(int i=0;i<12;i++)z[i]=x.first[i]&y.first[i];if(cnt(z)<480)continue;for(auto&w:c){B u;for(int i=0;i<12;i++)u[i]=z[i]&w.first[i];int k=cnt(u);best=max(best,k);cases++;if(k<480)continue;ge++;for(B X:x.second)for(B Y:y.second)for(B W:w.second)for(B T:eab){int n=0;for(int i=0;i<12;i++){uint64_t required=(X[i]&Y[i])|(X[i]&~W[i])|(Y[i]&~W[i]);n+=__builtin_popcountll(u[i]&~(required^T[i]));}beststrong=max(beststrong,n);strong++;}}}cout<<a.size()<<" "<<b.size()<<" "<<c.size()<<" max relax "<<best<<" /720 explored "<<cases<<" ge480 "<<ge<<" max strong "<<beststrong<<" strong cases "<<strong<<"\n";assert(a.size()==288&&b.size()==288&&c.size()==288&&best==496&&ge==8&&beststrong==364&&strong==1536);}
