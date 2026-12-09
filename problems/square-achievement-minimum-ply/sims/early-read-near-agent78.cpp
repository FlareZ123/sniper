// Strong uniform early-read upper, Agent78. The included file is the
// independently reconstructed signature and pure/one-quiet engine.
#define main prior_far_read_main
#include "early-read-linear-agent78.cpp"
#undef main
bool innerroot(Game&g,int b,int z){
 if(b==z||z==40)return false;
 U x=bit(40)|bit(b),o=bit(z);
 vector<int> first{0};for(int sid:g.one)first.push_back(sid);
 sort(first.begin(),first.end());first.erase(unique(first.begin(),first.end()),first.end());
 for(int d:g.order)if(!((x|o)&bit(d))&&!g.onequiet(x,o|bit(d),5,0,first))return false;
 for(int q=0;q<208;q++)if(!g.onequiet(x,o,5,g.one[q],g.nearNext[q]))return false;
 for(int t=0;t<36;t++)if(!g.onequiet(x,o,5,0,g.farNext[t]))return false;
 return true;
}
bool nearroot(Game&g,int b,int q){
 U x=bit(40)|bit(b);
 for(int sid:g.nearNext[q])if(!g.pure(x,0,5,sid))return false;
 for(int d:g.order)if(!(x&bit(d))&&!g.onequiet(x,bit(d),5,g.one[q],g.nearNext[q]))return false;
 return true;
}
bool needed(int i,int j,int n){
 const int mask[9]={178,372,252,511,495,116,250,309,50};
 if(i<9&&j<9)return (mask[i]>>j)&1;
 return ((i==3||i==4)&&j>=9)||((j==4||j==5)&&i>=9&&i<n-1)||(j>=9&&i==j-1)||(i==0&&j==9)||(i==9&&j==0);
}
int main(){Game g;int good=0,b=32;for(int z=0;z<81;z++)if(z!=40){bool ok=innerroot(g,b,z);assert(ok!=needed(z/9,z%9,20));good+=ok;}
 for(int q=0;q<208;q++){int i=g.near[q]/17,j=g.near[q]%17;bool ok=nearroot(g,b,q);assert(ok!=needed(i,j,20));good+=ok;}
 assert(good==196);cout<<"PASS 196 safe first cells in B17, 92 needed, calls="<<g.calls<<endl;
}
