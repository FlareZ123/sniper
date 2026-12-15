#define main oldmain
#include "allorder-trace.cpp"
#undef main
int main(int argc,char**argv){assert(argc==2);string row=argv[1];array<U,4> z{};for(int i=0;i<(int)row.size();i++){int x=stoi(row.substr(i,1),nullptr,16);for(int k=0;k<4;k++)if(x>>k&1)z[k]|=1u<<i;}Cover c(row.size(),z);for(int l=1;l<16;l++){for(int q:c.du[l])cout<<l<<" "<<q<<" 3\n";for(int q:c.dz[l])cout<<l<<" "<<q<<" 1\n";for(int q:c.do1[l])cout<<l<<" "<<q<<" 2\n";}}
