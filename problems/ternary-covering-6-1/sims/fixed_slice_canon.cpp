// Canonical five-coordinate slices of the four near-covers.
// g++ -O3 -std=c++17 fixed_slice_canon.cpp -o fixed_slice_canon
// ./fixed_slice_canon < ../im-results/near-covers.txt > fixed_slice_canon.log
#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <map>
#include <set>
#include <vector>
using namespace std;
int p[6]={1,3,9,27,81,243};
int hd(int a,int b){int k=0;for(int i=0;i<5;i++){k+=a%3!=b%3;a/=3;b/=3;}return k;}
vector<array<int,243>> P;
vector<int> canon(vector<int> a){vector<int>best;vector<array<int,6>> hist;array<int,6>lo;lo.fill(999);
 for(int x:a){array<int,6>r{};for(int y:a)r[hd(x,y)]++;hist.push_back(r);lo=min(lo,r);}
 for(size_t i=0;i<a.size();i++)if(hist[i]==lo){int x=a[i];vector<int>b;for(int y:a){int w=0;for(int j=0;j<5;j++)w+=((y/p[j]%3-x/p[j]%3+3)%3)*p[j];b.push_back(w);}for(auto&q:P){vector<int>c;for(int y:b)c.push_back(q[y]);sort(c.begin(),c.end());if(best.empty()||c<best)best=c;}}
 return best;}
int main(){array<int,5>q={0,1,2,3,4};do{for(int s=0;s<32;s++){array<int,243>a;for(int x=0;x<243;x++){int y=0;for(int j=0;j<5;j++)y+=((x/p[q[j]]%3)*(1+(s>>j&1))%3)*p[j];a[x]=y;}P.push_back(a);}}while(next_permutation(q.begin(),q.end()));assert(P.size()==3840);map<vector<int>,vector<array<int,3>>> D;vector<int>C;int x;while(cin>>x)C.push_back(x);assert(C.size()%72==0);for(int s=0;s<C.size()/72;s++)for(int j=0;j<6;j++)for(int z=0;z<3;z++){vector<int>A;for(int v=72*s;v<72*s+72;v++){int x=C[v];if(x/p[j]%3==z)A.push_back(x%p[j]+(x/(3*p[j]))*p[j]);}auto c=canon(A);D[c].push_back({s,j,z});}cout<<"classes="<<D.size()<<'\n';for(auto&[c,ls]:D){cout<<"size="<<c.size()<<" class=";for(auto a:ls)cout<<a[0]<<'.'<<a[1]<<'.'<<a[2]<<',';cout<<" canonical=";for(int x:c)cout<<x<<',';cout<<'\n';}}
