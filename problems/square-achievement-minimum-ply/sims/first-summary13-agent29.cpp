// Agent29: three hidden-first classes suffice for fixed P37, B17 read before X2.
#define main prior_uniform_main
#include "uniform13-agent29.cpp"
#undef main
int main(){Game g(22);U P=0;for(int i=0;i<9;i++)for(int j=0;j<9;j++)if((i>=2&&i<=6&&j>=2&&j<=6)||((i==0||i==8)&&j>=2&&j<=6&&j%2==0)||((j==0||j==8)&&i>=2&&i<=6&&i%2==0))P|=bit(i*9+j);assert(pc(P)==37&&g.ones.size()==244);g.P=P;++g.gen;
 W cover=0,A=(W(1)<<36)-1;for(int c:{30,31,38}){assert(P&bit(c));W v=0;for(int p=0;p<36;p++){int sid=g.ones[208+p];U x=bit(40)|bit(c);bool ok=true;for(int d:g.order)if(!(x&bit(d))&&!g.win(x,bit(d),5,sid)){ok=false;break;}if(ok)for(int k:g.states[sid].next)if(!g.win(x,0,5,k)){ok=false;break;}if(ok)v|=W(1)<<p;}cover|=v;cout<<"X2="<<c<<" good="<<popcount(v)<<" mask="<<hex<<v<<dec<<endl;}assert(cover==A);cout<<"THREE CLASSES COVER ALL 36 FAR FIRST PROFILES; full information thereafter"<<endl;}
