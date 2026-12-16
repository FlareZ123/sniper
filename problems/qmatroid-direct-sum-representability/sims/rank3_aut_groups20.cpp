// Exact projective row-automorphism census of the 216 relation-plane types.
#define RANK3_HIGH_SYM_LIBRARY
#include "rank3_highsym20.cpp"
int main(){using namespace rel;prepare();vector<Trans> stab;
 for(int a=0;a<5;a++)for(int b=0;b<5;b++)for(int c=0;c<5;c++)for(int d=0;d<5;d++)if(mod(a*d-b*c)){int f=a?a:b?b:c?c:d;if(f!=1)continue;Trans t;assert(canonicalize(rel::comb(X,Y,a,b),rel::comb(X,Y,c,d),t)==4);stab.push_back(t);}assert(stab.size()==120);
 string line;map<int,int> hist;long long mass=0;int count=0;
 while(getline(cin,line)){stringstream ss(line);int code,marked,pure,quad,common;string extra;if(!(ss>>code>>marked>>pure>>quad>>common)||ss>>extra)continue;auto P=decode(code);set<FMat> group;int autos=0,linespure=0;
 for(auto l:lines()){auto a=triple(X,Y,P,l.a),b=triple(X,Y,P,l.b),c=triple(X,Y,P,l.c);Trans t;if(canonicalize(a,b,t)!=4)continue;linespure++;auto cp=transform_matrix(t,c);for(auto g:stab)if(encode(transform_matrix(g,cp))==code){autos++;auto u=inverse3(fmul(g.u,t.u));for(int i=0;i<3;i++)for(int j=i+1;j<3;j++)swap(u[3*i+j],u[3*j+i]);group.insert(fnorm(u));}}
 assert(linespure==pure&&autos>0&&autos%(int)group.size()==0);for(auto a:group)for(auto b:group)assert(group.count(fnorm(fmul(a,b))));assert(372000%group.size()==0);hist[group.size()]++;mass+=372000/group.size();count++;cout<<code<<" "<<autos<<" "<<group.size()<<" "<<372000/group.size()<<endl;}
 assert(count==216);cout<<"HISTOGRAM\n";for(auto [k,v]:hist)cout<<k<<" "<<v<<endl;cout<<"TOTAL_BASIS_ORBITS "<<mass<<endl;}
