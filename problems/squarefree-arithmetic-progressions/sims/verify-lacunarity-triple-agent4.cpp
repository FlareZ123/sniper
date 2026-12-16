// Exact certificates for generalized three-letter grid construction.
#define main old_main
#include "verify-lacunarity-marker-agent4.cpp"
#undef main
const vector<Design> triple_designs={
 {"012102120210",2,{23,27,29,31,33},{13,24,30,34}},
 {"02120",1,{23,27,29,34},{13,24,30,31,33}},
 {"0120210",2,{24,29,30,33},{13,27,31,34,35}},
 {"010",0,{29,30,32},{24,25,26,27,28,31,33,34,35}},
 {"010",0,{23},{24,25,26,27,28,29,30,31,32,33,34}},
 {"020",0,{13},{23,24,27,29,30,31,33,34}},
 {"010",0,{13},{24,27,29,30,31,33,34,35}},
 {"010",0,{33,34},{24,25,26,27,28,29,30,31,32,35}},
 {"02120",1,{27,29,30,31},{13,23,24,33,34}}
};
constexpr int MAXP=326;
int triplebit(int a,int b,int c){assert(a!=b&&b!=c);int d=(b-a+3)%3,e=(c-b+3)%3;return 1<<(3*(2*(d-1)+e-1)+a);}
bool goodtriple(int m){for(int j=0;j<12;j+=3)if((m&(7<<j))==(7<<j))return true;return false;}
void verify_triple_design(const Design&d,const map<int,string>&B,vector<bool>&covered){
 int m=d.e.size(),r=d.marker;assert(m>=3&&0<=r&&r<m&&d.e.front()=='0'&&d.e.back()=='0');for(int i=1;i<m;++i)assert(d.e[i]!=d.e[i-1]);set<int>S(d.A.begin(),d.A.end());for(int x:d.C)assert(S.insert(x).second);
 vector<string> words;for(int x:S)words.push_back(B.at(x));check_family(words);
 for(int b=1;b<3;++b)for(int c=0;c<3;++c)if(c!=b){string w=d.e+tr(d.e,b)+tr(d.e,c);for(int u=0;u<m;++u)for(int z=1;z<m;++z)if(w.compare(u,z,w,u+z,z)==0){bool mismatch=false;for(int i=1;i<z;++i)mismatch|=((u+i)%m==r)!=((u+i+z)%m==r);assert(mismatch);}}
 vector<vector<int>>choice(m,d.C);choice[r]=d.A;
 vector<set<int>>pre(m+1),suf(m+1);pre[0].insert(0);suf[m].insert(0);
 for(int i=0;i<m;++i)for(int a:pre[i])for(int x:choice[i])if(a+x<=MAXP)pre[i+1].insert(a+x);
 for(int i=m-1;i>=0;--i)for(int a:suf[i+1])for(int x:choice[i])if(a+x<=MAXP)suf[i].insert(a+x);
 vector<vector<uint16_t>>mask(MAXP+1);for(int l:pre[m])mask[l].resize(l-2);
 for(int i=0;i<m;++i)for(int x:choice[i]){auto w=tr(B.at(x),d.e[i]-'0');for(int a:pre[i])for(int b:suf[i+1]){int l=a+x+b;if(l>MAXP)continue;assert(!mask[l].empty());for(int j=0;j+2<x;++j)mask[l][a+j]|=triplebit(w[j]-'0',w[j+1]-'0',w[j+2]-'0');if(i+1<m){int z=d.e[i+1]-'0';for(int y:choice[i+1])assert(B.at(y).substr(0,2)=="01");mask[l][a+x-2]|=triplebit(w[x-2]-'0',w[x-1]-'0',z);mask[l][a+x-1]|=triplebit(w[x-1]-'0',z,(z+1)%3);}}}
 int fresh=0;for(int l=1;l<MAXP;++l)if(!mask[l].empty())for(int g=1;g<=6&&l+g<=MAXP;++g)if(!mask[l+g].empty()){int run=0;for(int j=0;j<l-2;++j){if(goodtriple(mask[l][j])&&goodtriple(mask[l+g][j]))++run;else run=0;if(run>=g+1){for(int k=l;k<l+g;++k)if(!covered[k]){covered[k]=true;++fresh;}break;}}}
 cout<<"triple design "<<d.e<<" at "<<r<<": "<<fresh<<" intervals PASS"<<endl;
}
vector<string> sfwords(int n){vector<string> words;string w;auto dfs=[&](auto&&self)->void{if((int)w.size()==n){words.push_back(w);return;}for(char z='0';z<='2';++z){w+=z;if(sf(w))self(self);w.pop_back();}};dfs(dfs);return words;}
void verify_recurrence(){auto words=sfwords(16);assert(words.size()==798);for(auto&w:words){int m=0;for(int j=0;j+2<(int)w.size();++j)m|=triplebit(w[j]-'0',w[j+1]-'0',w[j+2]-'0');assert(goodtriple(m));}cout<<"length-16 words: "<<words.size()<<" triple recurrence PASS"<<endl;
 auto w11=sfwords(11);assert(w11.size()==204);for(auto&w:w11){int c[2][3]={};for(int j=0;j+1<(int)w.size();++j)++c[(w[j+1]-w[j]+3)%3-1][w[j]-'0'];int n=*min_element(c[0],c[0]+3)+*min_element(c[1],c[1]+3);assert(n>=2);}cout<<"length-11 pair multiplicity: "<<w11.size()<<" PASS"<<endl;
}
void verify_seed(const vector<string>&B){int arity=B.size()==2?2:3;assert(B.size()==(size_t)(1<<(arity-1)));int P=B[0].size();for(auto&b:B)assert(b.size()==(size_t)P);
 auto expand=[&](const string&t){string w;for(int i=0;i+arity<=(int)t.size();++i){int k=0;for(int j=1;j<arity;++j){int d=(t[i+j]-t[i+j-1]+3)%3;assert(d);k=2*k+d-1;}w+=tr(B[k],t[i]-'0');}return w;};
 map<string,int>res;auto shortwords=sfwords(arity+2);for(auto&t:shortwords){auto w=expand(t);for(int j=0;j<P;++j){auto a=w.substr(j,2*P);assert(a.size()==(size_t)(2*P));auto[it,fresh]=res.emplace(a,j);assert(fresh||it->second==j);}}
 auto words=sfwords(arity+4);for(auto&t:words){auto w=expand(t);assert(w.size()==(size_t)(5*P));for(int j=0;j<P;++j)for(int d=1;d<2*P;++d)assert(w.compare(j,d,w,j+d,d)!=0);}
 cout<<"arity="<<arity<<" P="<<P<<" alignment factors="<<res.size()<<" local checks="<<words.size()*P*(2*P-1)<<" PASS"<<endl;
}
void check_seed(int p,int alpha,const vector<string>&B){int P=B[0].size();assert(P%p==0&&0<=alpha&&alpha<p);vector<string>C;for(auto&b:B){string c;for(int j=alpha;j<P;j+=p)c+=b[j];C.push_back(c);}
 for(auto&c:C)assert(c[0]=='0');if(P/p>1)verify_seed(C);else for(auto&c:C)assert(c=="0");
 verify_seed(B);cout<<"step="<<p<<" scale="<<P<<" offset="<<alpha<<" PASS"<<endl;
}
void verify_all_seeds(){
 check_seed(3,0,{"012102010210121020","012101202102012101"});
 check_seed(4,3,{"102010210120210201210120","021012010210120212010210","012021012102120102101201","012021012102012101201021"});
 check_seed(5,0,{"01210","01202","02101","02120"});
 check_seed(6,0,{"012102","012021"});
 check_seed(7,0,{"0102120","0102012","0201021","0201210"});
 check_seed(8,0,{"010212021020102101201021201210201021012102120210","010212021012102120121020120210120102101210201021"});
 check_seed(9,0,{"012021020121021201021012010201202120102101201021201210","012101202120102101202102012102120121012021012102012021"});
 check_seed(10,0,{"010201210212010201210120102120210201021012102120210201202120","010210120212010201202102010210121021202101210201021201210201"});
 check_seed(11,0,{"010201202101210201021202101210201202101201021012021020102101201020","010201202101201020121021201021012102010210120212010201210120102101"});
 check_seed(12,0,{"010201202120102101210201021202102010210120212012102120210201021012021020","010201202120102101210201202102010210121021202102012021201210120212010201"});
 check_seed(14,0,{"010201202101201020120212010201210120102120210120102012021020121012010201202101201020","010201202101201020121012021020102101202120102120210201210212012102010212021020102101"});
 check_seed(15,0,{"010201202102012101201020120212010201210120210201021012102120102101202120121012010212021020","010201202102012101201020120210201021012102012101201020120212010201210120102101202102012101"});
 check_seed(16,0,{"010201202101210212010201202102010210120102012021201021012102120210120212010210120102012101202120","010201202101210212010201202102012101201020121020102101201021202101201020121012021020121012010201"});
 check_seed(20,0,{"01021201210212010210","01021201210120210201"});
 check_seed(21,0,{"021012102012101202120","021020120210120102101"});
 check_seed(22,0,{"0120210121020102101202","0120210121020121012010"});
}
int main(){vector<string>all={"01210212021012021201210","012102120210201021201210","0121021202102012021201210","01210212021020121021201210","0121021201210","012102010212021012021201210","0121020102120210121021201210","01210201021201210212010201210","012102010212012102012021201210","0121021201020120210201021201210","01210212021020102101201021201210","012102010212021012102012021201210","0121020102120121020120212010201210","01210201021201210212021012021201210"};map<int,string>B;for(auto s:all)assert(B.emplace(s.size(),s).second);
 vector<bool>covered(MAXP);for(auto&d:triple_designs)verify_triple_design(d,B,covered);for(int l=66;l<MAXP;++l)assert(covered[l]);cout<<"all 260 ratio intervals [66,326] PASS"<<endl;
 vector<string>longs;for(int l=24;l<=35;++l)longs.push_back(B.at(l));check_family(longs);verify_recurrence();verify_all_seeds();return 0;
}
