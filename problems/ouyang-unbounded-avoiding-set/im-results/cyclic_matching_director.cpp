// Exact enumeration of the minimum cyclic order admitting k=3 or 4 missing labels.
// C++17. No randomness. All affine orbits of Sidon label sets; includes nonunit differences.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <set>
#include <vector>
using U=uint32_t;
int q,k;
U full;
int pc(U x){return __builtin_popcount(x);}
U rot(U x,int s){assert(0<=s && s<q); return ((x<<s)|(x>>(q-s)))&full;}
std::vector<int> elems(U x){std::vector<int> a;while(x){int i=__builtin_ctz(x);a.push_back(i);x&=x-1;}return a;}
U canonical(const std::vector<int>& s){U z=full;for(int a:s)for(int d=1;d<q;d++)if(std::gcd(d,q)==1){U t=0;for(int b:s)t|=1u<<(((b-a+q)*d)%q);z=std::min(z,t);}return z;}
void labels(std::vector<int>& s,int next,std::set<U>& out){if((int)s.size()==k){U diffs=0;for(int a:s)for(int b:s)if(a!=b){U bit=1u<<((a-b+q)%q);if(diffs&bit)return;diffs|=bit;}out.insert(canonical(s));return;}for(int x=next;x<=q-(k-(int)s.size());x++){s.push_back(x);labels(s,x+1,out);s.pop_back();}}
void show(U x){for(int i:elems(x))std::cout<<i<<',';}
int main(int argc,char**argv){if(argc!=3)return 2;k=std::stoi(argv[1]);q=std::stoi(argv[2]);if(k<2||k>4||q<2||q>27)return 2;full=(1u<<q)-1;std::set<U> seeds;std::vector<int> start{0};labels(start,1,seeds);
 uint64_t cases=0;int maxscore=0;U bestS=0,bestX=0,bestB=0;
 for(U S:seeds){auto s=elems(S);for(U X=1;X<=full;X+=2){int a=pc(X);if(a<k||a>k*q/(2*k-1))continue;++cases;U N[4]={},all=0;for(int i=0;i<k;i++){N[i]=rot(X,s[i]);all|=N[i];}U P=0;for(int i=0;i<k;i++){U others=0;for(int j=0;j<k;j++)if(i!=j)others|=N[j];U only=N[i]&~others;P|=rot(only,(q-s[i])%q);}int score=a+q-pc(all)+pc(P);if(score>maxscore){maxscore=score;bestS=S;bestX=X;U seen=0;bestB=full^all;for(int i=0;i<k;i++){U others=0;for(int j=0;j<k;j++)if(i!=j)others|=N[j];for(int b:elems(N[i]&~others)){int x=(b-s[i]+q)%q;if(!(seen>>x&1)){seen|=1u<<x;bestB|=1u<<b;}}}assert(pc(bestB)+pc(X)==score);}}
 }
 std::cout<<"k="<<k<<" q="<<q<<" orbits="<<seeds.size()<<" masks="<<cases<<" max="<<maxscore<<'\n';
 if(maxscore>q){std::cout<<"S=";show(bestS);std::cout<<" A=";U A=0;for(int x:elems(bestX))A|=1u<<((q-x)%q);show(A);std::cout<<" B=";show(bestB);std::cout<<'\n';for(int a:elems(A)){int d=0;for(int b:elems(bestB))d+=(bestS>>((a+b)%q))&1;assert(d<=1);}for(int b:elems(bestB)){int d=0;for(int a:elems(A))d+=(bestS>>((a+b)%q))&1;assert(d<=1);}}
}
