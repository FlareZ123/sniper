#define main oldmain
#include "leaf_minimum_agent26.cpp"
#undef main
int main(){for(int s=1;s<=12;s++){Search a(6,s);a.I={9,10,12,21,33,38,40};auto B=a.intersectq(33);auto pI=a.ideal(a.I,a.I,s),pB=a.ideal(a.I,B,0);auto si=a.socle(pI),sb=a.socle(pB);cout<<"s="<<s<<" I="<<si.size()<<" B="<<sb.size();auto next=pI;for(int t=s-1;t>=0;t--){auto p=a.ideal(a.I,B,t);auto w=a.socle(p,&next);cout<<" t"<<t<<"="<<w.size();if(!w.empty()&&t==1){cout<<" v=";for(int z:a.unit)cout<<w[0]/z%a.rad;}next.swap(p);}cout<<endl;}}
