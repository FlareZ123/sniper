#include <array>
#include <atomic>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <thread>
#include <vector>
using namespace std;
constexpr int K=823543;
int key(uint64_t b){int a[256]={1};for(int c=0;c<8;c++){int col=0;for(int r=0;r<8;r++)col|=((b>>(8*r+c))&1)<<r;for(int s=255;s>=0;s--){int v=a[s];if(!v)continue;int m=col&~s;while(m){int t=m&-m;m-=t;a[s|t]=(a[s|t]+v)%7;}}}int cc[7]={};for(int s=0;s<256;s++){int j=8-__builtin_popcount(s);if(j<7)cc[j]+=a[s];}int k=0;for(int j=6;j>=0;j--)k=k*7+cc[j]%7;return k;}
int main(int argc,char**argv){if(argc!=2)return 2;vector<uint64_t>w(K);ifstream f(argv[1],ios::binary);if(!f.read((char*)w.data(),8ull*K)||f.peek()!=EOF)return 3;atomic<int> bad(0);vector<thread>ts;for(int t=0;t<4;t++)ts.emplace_back([&,t]{for(int k=t;k<K;k+=4)if(w[k]==UINT64_MAX||key(w[k])!=k)bad++;});for(auto&t:ts)t.join();cout<<"verified="<<K-bad<<" bad="<<bad<<"\n";return bad?1:0;}
