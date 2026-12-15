// All relabellings of the ten A47 rho=4 classes, tested against exact affine systems.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;using U=uint64_t;constexpr int N=9,M=36;constexpr U mask=(1ull<<M)-1;
int bit(int i,int j){if(i>j)swap(i,j);return j*(j-1)/2+i;}
struct System{int id,m;string word,flags;vector<U> e;bool accept(U x)const{for(U a:e)if(__builtin_parityll((a&mask)&x)!=(a>>M))return false;return true;}};
int main(int argc,char**argv){
 ifstream f(argc>1?argv[1]:"nine17_constraints.txt");assert(f);
 vector<System>S;System s;int k;while(f>>s.id>>s.m>>s.word>>s.flags>>k){s.e.resize(k);for(U&a:s.e)f>>a;S.push_back(s);}
 assert(S.size()==162);
 vector<U> classes={272769024ull,369640336ull,4042007098ull,4664607696ull,6543655362ull,17721001217ull,19378811053ull,23673446906ull,34634604544ull,51560056100ull},positive;
 for(U code:classes){
  unsigned r[N]={};for(int j=1;j<N;j++)for(int i=0;i<j;i++)if(code>>bit(i,j)&1)r[i]|=1u<<j;else r[j]|=1u<<i;
  array<int,N> p;iota(p.begin(),p.end(),0);bool found=false;long long perms=0,tests=0;
  do{
   ++perms;U x=0;for(int j=1;j<N;j++)for(int i=0;i<j;i++)if(r[p[i]]>>p[j]&1)x|=1ull<<bit(i,j);
   for(auto&s:S){
    ++tests;if(s.accept(x)){
     cout<<"YES "<<code<<" "<<s.id<<" "<<x<<" "<<s.word<<" "<<s.flags<<" ";
     for(int v:p)cout<<v;cout<<" perms="<<perms<<" tests="<<tests<<"\n";
     found=true;positive.push_back(code);break;
    }
   }
   if(found)break;
  }while(next_permutation(p.begin(),p.end()));
  if(!found){assert(perms==362880&&tests==58786560);cout<<"NO "<<code<<" perms="<<perms<<" tests="<<tests<<"\n";}
  cout.flush();
 }
 assert(positive==vector<U>{51560056100ull});
}
