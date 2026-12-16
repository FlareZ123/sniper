// Uniform strong upper for the complete early-read / alphabet tradeoff.
#define main previous_far_main
#include "early-read-linear-agent78.cpp"
#undef main
#include <bitset>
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
int main(){
 Game g;const vector<int> menu={22,30,38,42,58,32,48,50,31,39,41,49};
 const int want[]={0,0,39,22,16,10,8,6,4,3,2,1,0};
 bitset<289> common;common.set();common.reset(4*17+4);
 uint64_t far=(1ULL<<36)-1;
 for(int k=1;k<=12;k++){int b=menu[k-1];g.memo.clear();
 bitset<289> bad;uint64_t bf=0;
 for(int z=0;z<81;z++)if(z!=40&&!innerroot(g,b,z))bad.set(z/9*17+z%9);
 for(int q=0;q<208;q++)if(!nearroot(g,b,q))bad.set(g.near[q]);
 for(int t=0;t<36;t++)if(!g.farroot(b,t))bf|=1ULL<<t;
 common&=bad;far&=bf;
 if(k>=2){assert(common.count()==want[k]);
 if(k==2){assert(far==(1ULL<<5));assert(g.root(30,g.clipped(5,0)));
 const int I[]={16,76,126,254,495,76,20,64,0};
 for(int i=0;i<17;i++)for(int j=0;j<17;j++){
 bool need=i<9&&j<9?((I[i]>>j)&1):(i==4&&j>=9);
 assert(common[i*17+j]==need);}
 }else {assert(far==0);for(int i=0;i<17;i++)for(int j=0;j<17;j++)if(max(i,j)>=9)assert(!common[i*17+j]);}}
 cout<<"k="<<k<<" b="<<b<<" near="<<common.count()<<" far-profiles="<<popcount(far)<<" calls="<<g.calls<<endl;
 }
 cout<<"PASS uniform strong tradeoff"<<endl;
}
